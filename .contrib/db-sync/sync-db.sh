#!/bin/bash
# Git may launch the wrapper from sh. Also support "zsh sync-db.sh ..." on macOS.
if [ -z "${BASH_VERSION:-}" ]; then
	exec /bin/bash "$0" "$@"
fi
set -euo pipefail
export LC_ALL=C
script_dir=$(CDPATH= cd -P -- "$(dirname -- "$0")" && pwd)
unset CDPATH

die() {
	printf 'db sync: %s\n' "$*" >&2
	exit 1
}

usage() {
	cat <<'HELP'
Usage: sync-db.sh [--source auto|repo|release|actions] [--force]
	[--release-repo OWNER/REPO] [--repo OWNER/REPO] [--run-id ID]
Usage: sync-db.sh --install-hook | --check-hook | --update-hook | --rollback-hook

Default: try Release, Actions, the last verified download, then the tracked DB.
Use --source repo to restore the tracked DB. --force discards unstaged DB edits.
--install-hook   Install or update automatic downloads after a checkout.
--check-hook     Compare the installed client with this copy (exit 2 if different or absent).
--update-hook    Update an installed client from this copy without changing Git settings.
--rollback-hook  Restore the previous native client offline.
HELP
}

source_mode=auto
requested_repo=
requested_run=
release_repo=${ATT_DB_RELEASE_REPOSITORY:-ATTWoWAddon/AllTheThings-DB}
force=false
hook_action=
argument_count=$#
while (( $# )); do
	case $1 in
		--install-hook|--check-hook|--update-hook|--rollback-hook)
			[[ $argument_count = 1 ]] || die "Use $1 on its own"
			hook_action=$1 ;;
		--force) force=true ;;
		-h|--help) usage; exit 0 ;;
		--source|--repo|--release-repo|--run-id)
			[[ $# -ge 2 && -n $2 ]] || die "Missing value for $1"
			case $1 in
				--source) source_mode=$2 ;;
				--repo) requested_repo=$2 ;;
				--release-repo) release_repo=$2 ;;
				--run-id) requested_run=$2 ;;
			esac
			shift ;;
		*) die "Unknown argument: $1 (see --help)" ;;
	esac
	shift
done
case $source_mode in
	auto|repo|release|actions) ;;
	*) die 'Expected --source auto, repo, release or actions' ;;
esac
if [[ -n $requested_run ]]; then
	[[ $requested_run =~ ^[1-9][0-9]*$ ]] || die '--run-id must be a positive Actions run ID'
	[[ $source_mode = actions && -n $requested_repo ]] || die '--run-id requires --source actions and --repo OWNER/REPO'
fi

root=$(git rev-parse --show-toplevel) || die 'Run inside a Git worktree'
cd -- "$root"

# DB manifest suffixes and sync records use the same canonical name. Only
# select a known implementation, never run a command named by a sync record.
readonly file_hash_algorithm=sha256
configure_hash() {
	case $1 in
		sha256)
			hash_width=64
			if command -v sha256sum >/dev/null; then
				hash_command=(sha256sum)
			else
				hash_command=(shasum -a 256)
			fi ;;
		*) die "Unsupported file hash algorithm: $1" ;;
	esac
	command -v "${hash_command[0]}" >/dev/null || die "No checksum tool available for $1."
}

if [[ -n $hook_action ]]; then
	# Hook fingerprints have a separate, fixed SHA-256 allowlist.
	configure_hash sha256
	source "$script_dir/install-hook.sh"
	manage_hook "$hook_action"
	exit 0
fi

# Without a HEAD log, --apply can look like a normal detached checkout.
# Only a hook supplies the old HEAD. Manual sync must remain a way out.
possible_apply_checkout() {
	local from=${ATT_DB_CHECKOUT_FROM:-} original branches status=0
	# A new worktree has an all-zero old ID and may already have ORIG_HEAD.
	[[ $from == *[!0]* ]] || return 1
	git symbolic-ref -q HEAD >/dev/null && return 1
	original=$(git rev-parse --verify -q ORIG_HEAD) || return 1
	# A rebase needs a clean index and worktree, even with --autostash.
	# A pull can leave ORIG_HEAD set while a switch carries over generated
	# files. Let normal sync verify those files and protect any user edits.
	git --no-optional-locks diff --quiet --no-ext-diff --ignore-submodules=all -- db || status=$?
	case $status in
		0) ;;
		1) return 1 ;;
		*) return 0 ;;  # An error cannot prove this is a normal switch.
	esac
	# ORIG_HEAD names the topic, not necessarily the branch we started on.
	# A named topic still points at its original tip until replay finishes.
	# Do not let a superseded tip suppress the next unrelated checkout.
	if [[ $from != "$original" && $from != "$(git rev-parse HEAD)" ]]; then
		branches=$(git for-each-ref --count=1 --format='%(refname)' --points-at="$original" refs/heads) || return 0
		[[ -n $branches ]] || return 1
	fi
	return 0
}

# Both post-checkout launchers, including previously installed ones, enter
# here without arguments. Check the destination worktree before any download,
# cache restore, stamp change or handoff to PowerShell on Git for Windows.
skip_automatic_sync() (
	local dir subject entries
	export GIT_NO_LAZY_FETCH=1
	dir=$(git rev-parse --absolute-git-dir) || exit 0
	[[ ! -d $dir/rebase-merge && ! -d $dir/rebase-apply ]] || exit 0
	# --apply can run post-checkout BEFORE creating rebase-apply. Its HEAD
	# reflog already records the temporary checkout. Replaying a DB edit
	# requires a clean tree even when a complete offline cache is available.
	subject=$(git reflog show -1 --format=%gs --no-show-signature --no-notes HEAD 2>/dev/null) || subject=
	case $subject in
		*' (start): checkout '*) exit 0 ;;
	esac
	if [[ -z $subject ]] && possible_apply_checkout; then
		printf '%s\n' 'db sync: No HEAD reflog. This may be a rebase. Skipping automatic DB sync.' \
			'Run sync-db.sh or sync-db.cmd manually after checkout or rebase.' >&2
		exit 0
	fi
	[[ $(git config --bool core.sparseCheckout) == true ]] || exit 1
	# S marks a skip-worktree entry, including a collapsed sparse directory.
	# A manually deleted tracked file still has a regular index entry.
	entries=$(git ls-files --sparse -t -- db) || exit 0
	[[ -n $entries ]] && ! grep -qv '^S ' <<< "$entries"
)

if [[ $source_mode == auto ]] && skip_automatic_sync; then exit 0; fi

# Git for Windows runs hooks in its POSIX shell. Use the same native client as cmd.
case "$(uname -s)" in
	MINGW*|MSYS*|CYGWIN*)
		args=(--source "$source_mode" --release-repo "$release_repo")
		if $force; then args+=(--force); fi
		if [[ -n $requested_repo ]]; then args+=(--repo "$requested_repo"); fi
		if [[ -n $requested_run ]]; then args+=(--run-id "$requested_run"); fi
		exec powershell.exe -NoLogo -NoProfile -NonInteractive -ExecutionPolicy Bypass \
			-File "$script_dir/sync-db.ps1" "${args[@]}" ;;
esac

source "$script_dir/fetch-db.sh"
command -v jq >/dev/null || die 'jq is required to read and write DB sync records.'
configure_hash "$file_hash_algorithm"

# Compare sorted manifests. Hash the files in batches, including ignored files
# and dot directories. Never follow a link out of the worktree.
hash_tree() (
	local directory=$1
	[[ ! -L $directory && ( ! -e $directory || -d $directory ) ]] || die "Expected a DB directory: $directory"
	[[ -d $directory ]] || exit 0
	cd -- "$directory" || return 1
	find . ! -type f ! -type d -print > "$tmp/special" || return 1
	[[ ! -s $tmp/special ]] || die "Unsupported file in DB: $(head -1 "$tmp/special")"
	find . -type f -print0 > "$tmp/paths" || return 1
	[[ -s $tmp/paths ]] || exit 0
	xargs -0 "${hash_command[@]}" < "$tmp/paths" |
		awk -v width="$hash_width" '
			substr($0,width+1,4)!="  ./" || $0 ~ /[[:cntrl:]\\]/ {exit 1}
			{print substr($0,1,width+2) substr($0,width+5)}
		' | sort
)

normalize_manifest() {
	# Older Windows exports used a UTF-8 BOM, CRLF and backslash paths.
	awk -v width="$hash_width" '
		NR==1 { sub(/^\357\273\277/, "") }
		{
			sub(/\r$/, "")
			hash = substr($0,1,width)
			path = substr($0,width+3)
			gsub(/\\/, "/", path)
			if (hash !~ /^[0-9a-fA-F]+$/ || length(hash)!=width || substr($0,width+1,2)!="  " ||
				!length(path) || path ~ /[[:cntrl:]:]/ || path ~ /(^|\/)(\.\.?)?(\/|$)/ ||
				seen[tolower(path)]++) exit 1
			print tolower(hash) "  " path
		}
		END {if (!NR) exit 1}
	' "$1" | sort
}

unpack_bundle() {
	local archive=$1 destination=$2
	# Check the central directory before extraction, then verify the actual tree.
	unset UNZIP UNZIPOPT ZIPINFO ZIPINFOOPT
	unzip -Z1 "$archive" > "$tmp/names" || return 1
	unzip -Z -l "$archive" > "$tmp/modes" || return 1
	if grep -q '^l' "$tmp/modes"; then die 'Symlink in DB archive'; fi
	awk '
		{
			sub(/\/$/, "")
			if (!length || /[[:cntrl:]:\\]/ || /(^|\/)(\.\.?)?(\/|$)/ ||
				seen[tolower($0)]++) exit 1
		}
	' "$tmp/names" || die 'Unsafe or duplicate path in DB archive'
	mkdir "$destination" || return 1
	unzip -qq -n "$archive" -d "$destination" </dev/null
}

checkout_repo() {
	# The private index applies Git filters without modifying staged files or
	# recursively firing post-checkout. Support sparse and linked worktrees.
	mkdir "$tmp/checkout"
	GIT_INDEX_FILE=$tmp/index git -c core.sparseCheckout=false read-tree --prefix=db/ "$commit:db"
	GIT_INDEX_FILE=$tmp/index git checkout-index --ignore-skip-worktree-bits \
		--prefix="$tmp/checkout/" --all
	[[ -d $tmp/checkout/db ]] || die "No tracked db files at ${commit:0:12}"
	hash_tree "$tmp/checkout/db" > "$tmp/repo"
}

read_record() {
	# Read the same JSON as earlier clients. A missing or malformed record
	# provides no evidence that local modifications belong to this tool.
	if [[ ! -f $stamp ]] || ! jq -e -s 'length == 1 and (.[0]|type=="object")' "$stamp" >/dev/null 2>&1; then
		return
	fi
	jq -e --arg algorithm "$file_hash_algorithm" '
		(has("file_hash_algorithm") | not) or .file_hash_algorithm == $algorithm
	' "$stamp" >/dev/null || die 'Unsupported file hash algorithm in DB sync record'
	jq -r '[.commit,.channel,.repository,.run_id,.release_tag,.git_object_format,
			.artifact_commit,.artifact_object_format]
			| map((. // "") | tostring | select(test("^[a-zA-Z0-9_./-]*$")))
			| select(length==8) | join("|")' "$stamp" > "$tmp/fields"
	[[ -s $tmp/fields ]] || return
	IFS='|' read -r old_commit old_channel old_repository old_run_id old_release_tag \
		old_git_object_format old_artifact_commit old_artifact_object_format < "$tmp/fields"
	if jq -e '.files | type == "object" and length>0' "$stamp" >/dev/null; then
		jq -r '.files | to_entries[] | (.value + "  " + .key)' "$stamp" | sort > "$tmp/old"
	fi
}

already_installed() {
	[[ $force = false && $commit = "$old_commit" && -s $tmp/old ]] || return 1
	cmp -s "$tmp/old" "$tmp/current" || return 1
	case "$source_mode:$old_channel" in
		repo:repo) return 0 ;;
		auto:release|release:release)
			[[ $old_repository = "$release_repo" ]] &&
				[[ $old_release_tag = "db-${old_artifact_commit:-$commit}" ||
					$old_release_tag =~ ^db-[0-9]{4}-W(0[1-9]|[1-4][0-9]|5[0-3])$ ]] ;;
		actions:actions|actions:actions-legacy)
			[[ $old_repository = "${repositories[0]}" ]] || return 1
			if [[ -n $requested_run ]]; then
				[[ $old_channel == actions && $old_run_id == "$requested_run" ]]
			else
				# Old bundle stamps do not distinguish PR previews from pushes.
				[[ $old_channel == actions-legacy ]] || jq -e '.run_access == "automatic"' "$stamp" >/dev/null
			fi ;;
		*) return 1 ;;
	esac
}

# Following checkout, Git updates only changed paths. Every other local path
# must still match the prior install, including files that have disappeared.
matches_checkout() {
	[[ $old_commit != "$commit" && $old_commit =~ ^([a-f0-9]{40}|[a-f0-9]{64})$ ]] || return 1
	git -c core.quotePath=false diff --no-renames --name-only "$old_commit" "$commit" -- db \
		> "$tmp/changed" || return 1
	awk -v width="$hash_width" '
		FILENAME==ARGV[1] {changed[substr($0,4)]=1; next}
		{p=substr($0,width+3); hash=substr($0,1,width)}
		FILENAME==ARGV[2] {repo[p]=hash; next}
		FILENAME==ARGV[3] {previous[p]=hash; paths[p]=1; next}
		{current[p]=hash; paths[p]=1}
		END {
			for (p in paths)
				if (current[p]!=previous[p] && (!(p in changed) || current[p]!=repo[p]))
					exit 1
		}
	' "$tmp/changed" "$tmp/repo" "$tmp/old" "$tmp/current"
}

protect_edits() {
	if $force || cmp -s "$tmp/current" "$tmp/new" || cmp -s "$tmp/current" "$tmp/old"; then
		return
	fi
	if [[ ! -f $tmp/repo ]]; then checkout_repo; fi
	if cmp -s "$tmp/current" "$tmp/repo"; then return; fi
	if [[ ! -f $tmp/old && -n $old_commit ]] && previous_manifest; then
		normalize_manifest "$tmp/previous.manifest" > "$tmp/old" || die 'Invalid previous manifest'
		if cmp -s "$tmp/current" "$tmp/old"; then return; fi
	fi
	if [[ -s $tmp/old ]] && matches_checkout; then return; fi
	die 'Local db changes were found. Save them before switching sources.'
}

guard_staged() {
	git diff --cached --quiet "$commit" -- db || die 'Local db changes are staged. Commit or unstage them first.'
}

write_record() {
	jq -Rn --arg fmt "$object_format" --arg id "$commit" --arg channel "$channel" \
		--arg repo "$repository" --arg run "$run_id" --arg tag "$release_tag" \
		--arg access "${run_access:-}" \
		--arg algorithm "$file_hash_algorithm" --argjson width "$hash_width" \
		--arg format "$artifact_object_format" --arg oid "$artifact_commit" '
		def optional: if . == "" then null else . end;
		{git_object_format:$fmt, commit:$id, channel:$channel, repository:($repo|optional),
		run_id:($run|optional|if . then tonumber else null end), release_tag:($tag|optional),
		artifact_object_format:($format|optional), artifact_commit:($oid|optional),
		file_hash_algorithm:$algorithm,
		files: (reduce inputs as $line ({}; .[$line[($width+2):]] = $line[:$width]))}
		| if $channel == "actions" then .run_access = $access else . end
	' < "$tmp/new" > "$pending"
}

cleanup() {
	local status=$?
	trap - EXIT HUP INT TERM
	set +e
	# The pending record disappears only after the final rename succeeds.
	if [[ -n $pending && -e $pending ]]; then
		if [[ -d $tmp/backup ]]; then
			if [[ -d db ]]; then mv db "$tmp/uncommitted"; fi
			if [[ -e db ]] || ! mv "$tmp/backup" db; then
				printf 'db sync: could not roll back. Original DB saved in %s/backup\n' "$tmp" >&2
				tmp=
				status=1
			fi
		elif [[ $had_db = false && -n $selected && ! -e $selected && -d db ]]; then
			mv db "$tmp/uncommitted"
		fi
		rm -f -- "$pending"
	fi
	if [[ -n $tmp ]]; then rm -rf -- "$tmp"; fi
	rmdir "$lock"
	exit "$status"
}

commit=$(git rev-parse --verify HEAD)
object_format=$(git rev-parse --show-object-format)
[[ $object_format:$commit =~ ^(sha1:[0-9a-f]{40}|sha256:[0-9a-f]{64})$ ]] || die 'Invalid Git object ID'
stamp=$(git rev-parse --path-format=absolute --git-path att-db-sync.json)
[[ ! -L $stamp && ( ! -e $stamp || -f $stamp ) ]] || die "Invalid DB sync record: $stamp"
source "$script_dir/cache-db.sh"
lock=$stamp.lockdir
tmp= pending= selected= had_db=true
mkdir "$lock" 2>/dev/null || die "Another db sync is running or lock unavailable: $lock"
trap cleanup EXIT
trap 'exit 1' HUP INT TERM
tmp=$(mktemp -d "$root/.db-sync-XXXXXXXX")
guard_staged
db_repositories
old_commit= old_channel= old_repository= old_run_id= old_release_tag=
old_git_object_format= old_artifact_commit= old_artifact_object_format=
read_record
hash_tree db > "$tmp/current"
if already_installed; then
	printf 'DB is already synchronized for %s from %s.\n' "${commit:0:12}" "$old_channel"
	exit 0
fi

warning=
# Only a missing download can trigger fallback. Never mask a bad download.
if [[ $source_mode != repo ]] && fetch_db; then
	normalize_manifest "$tmp/manifest" > "$tmp/expected" || die 'Invalid DB checksum manifest'
	if [[ $channel != actions-legacy ]]; then unpack_bundle "$tmp/bundle.zip" "$tmp/downloaded"; fi
	selected=$tmp/downloaded
	hash_tree "$selected" > "$tmp/new"
	cmp -s "$tmp/expected" "$tmp/new" || die 'Checksum mismatch or unexpected DB file list'
	provenance="$repository $channel${release_tag:+ $release_tag}${run_id:+ run $run_id}"
elif [[ $source_mode == auto ]] && verify_db_cache; then
	IFS='|' read -r cached_channel repository run_id release_tag artifact_object_format artifact_commit < "$tmp/cache-meta"
	channel=cache
	selected=$tmp/cached
	provenance="cached $repository $cached_channel $artifact_commit"
	warning="No download for ${commit:0:12}. Using cached DB from $artifact_commit, which may be incompatible."
else
	channel=repo repository= run_id= release_tag= artifact_object_format= artifact_commit=
	checkout_repo
	selected=$tmp/checkout/db
	cp "$tmp/repo" "$tmp/new"
	provenance='repository HEAD'
	if [[ $source_mode == auto ]]; then
		warning="No download for ${commit:0:12} and no usable DB cache. Using repository HEAD."
	fi
fi
protect_edits
pending=$(mktemp "$stamp.XXXXXXXX")
write_record
[[ $(git rev-parse HEAD) = "$commit" ]] || die 'HEAD changed during synchronization'
guard_staged
hash_tree db > "$tmp/recheck"
cmp -s "$tmp/current" "$tmp/recheck" || die 'Local db changed during synchronization'
if [[ -d db ]]; then mv db "$tmp/backup"; else had_db=false; fi
mv "$selected" db
mv -f "$pending" "$stamp"
if [[ -n $warning ]]; then printf 'db sync: warning: %s\n' "$warning" >&2; fi
# A preview still needs a stamp for edit protection, but never replaces the
# last eligible download. Legacy pairs already require a successful push.
case $channel:${run_access:-} in
	release:*|actions:automatic|actions-legacy:*)
		save_db_cache || printf 'db sync: warning: Could not save the last verified DB.\n' >&2 ;;
esac
printf 'Synchronized %d db files for %s from %s.\n' "$(wc -l < "$tmp/new")" "${commit:0:12}" "$provenance"
