# Sourced by sync-db.sh. Install a client that survives older checkouts.
hook_digest() {
	tr -d '\r' < "$1" | "${hash_command[@]}" | cut -d ' ' -f 1
}

stock_att_hooks() {
	local entry directory path digest
	git worktree list --porcelain -z > "$staging/worktrees" || return 1
	while IFS= read -r -d '' entry; do
		[[ $entry = worktree\ * ]] || continue
		directory=${entry#worktree }/.githooks
		[[ ! -L $directory ]] || return 1
		for path in "$directory"/*; do
			[[ -f $path && -x $path && $path != *.sample ]] || continue
			[[ ! -L $path ]] || return 1
			digest=$(hook_digest "$path") || return 1
			# Only replace the opt-in ATT hook path when every linked checkout
			# has stock scripts (including the earlier launchers).
			case "${path##*/}:$digest" in
				post-checkout:8a6722a767d8a5aaf0694b48f238644382d9f95ca16da5b0c261ab2ff2bac90d|\
				post-checkout:7fae3fac354bc105802afa75c5a814f8caff33dbbca53903ef687a26d0e41e41|\
				post-checkout:6f35213fe62fa3281a9dce66dcdc8156c0c6b287a9f22e031dbd109f9526956d|\
				run-db-sync:05aa61a0510f3c7ff8d1ca61b7553ccf7ba8c33f3cd9cba5b028fb7d90360ff5|\
				run-db-sync:acffb18f433c75b39ce0c9488a0db3f72e2bf5e1f49fd6b682b6bf1b46350ea6|\
				run-db-sync:65c097ebd4be57291e925387518d3851b3e70f13295b8ff5cd2191ab696a3be4) ;;
				*) return 1 ;;
			esac
		done
	done < "$staging/worktrees"
}

has_other_hooks() {
	local path
	for path in "$1"/*; do
		if [[ -f $path && -x $path && $path != *.sample && $path != "$hook" ]]; then
			return 0
		fi
	done
	return 1
}

# A client is identified by its files, not HEAD. The reviewed tools may come
# from a different clone, or be installed while an older commit is checked out.
client_key() (
	local dir=$1 name digest records
	local files=()
	[[ -d $dir && ! -L $dir ]] || return 1
	cd -- "$dir" || return 1
	# Only a pre-cache installed client can omit cache-db.sh. A damaged
	# current launcher still prints --help, then fails on its first sync.
	for name in "${client_files[@]}"; do
		if [[ $2 = installed && $name = cache-db.sh && ! -e $name && ! -L $name ]]; then
			# Accept only a confirmed absence of the dependency. A read
			# error must not turn an incomplete install into a backup.
			if grep -Fq 'cache-db.sh' sync-db.sh; then
				return 1
			else
				[[ $? = 1 ]] || return 1
			fi
			continue
		fi
		[[ -f $name && -s $name && ! -L $name ]] || return 1
		files+=("$name")
	done
	# Git for Windows defaults to " *" before each filename, Unix to two
	# spaces. Request binary mode everywhere so identical clients have one ID.
	records=$("${hash_command[@]}" -b "${files[@]}") || return 1
	if [[ ${3:-} = legacy-text ]]; then
		# Early Unix installations hashed the text marker. The fixed filenames
		# contain no asterisks, so only the marker changes, never a file digest.
		records=${records//\*/ }
	fi
	digest=$(printf '%s\n' "$records" | "${hash_command[@]}" | cut -d ' ' -f 1) || return 1
	[[ $digest =~ ^[0-9a-f]{64}$ ]] || return 1
	printf 'sha256-%s\n' "$digest"
)

verify_client() {
	[[ $1 =~ ^sha256-[0-9a-f]{64}$ && -x $clients/$1/sync-db.sh ]] || return 1
	[[ $(client_key "$clients/$1" installed) = "$1" ||
		$(client_key "$clients/$1" installed legacy-text) = "$1" ]]
}

save_client() {
	local src=$1 key=$2 name
	if [[ ! -e $clients/$key && ! -L $clients/$key ]]; then
		mkdir "$staging/$key"
		for name in "${client_files[@]}"; do
			if [[ $name = cache-db.sh && ! -e $src/$name ]]; then continue; fi
			cp "$src/$name" "$staging/$key/$name"
		done
		chmod +x "$staging/$key/sync-db.sh"
		[[ $(client_key "$staging/$key" installed) = "$key" ]] || die 'Client changed while being copied'
		mv "$staging/$key" "$clients/$key"
	fi
	verify_client "$key" || die "Invalid client snapshot at $clients/$key"
}

# Keep the documented launch paths stable. Both launchers read one complete
# selection and keep using that directory, even if another worktree updates it.
write_launchers() {
	# Export Git's old HEAD for the --apply check when reflogs are off.
	# Previous clients ignore the variable and take no extra arguments.
	cat > "$staging/post-checkout" <<'HOOK'
#!/bin/sh
# AllTheThings DB sync
[ "$3" = 1 ] || exit 0
export ATT_DB_CHECKOUT_FROM="$1"
/bin/bash "$(dirname "$0")/../sync-db.sh" || :
HOOK
	# Accept the exact prior handler during upgrade, never a local edit.
	sed '/^export ATT_DB_CHECKOUT_FROM=/d' "$staging/post-checkout" > "$staging/previous-handler"
	cat > "$staging/sync-db.sh" <<'BASH'
#!/bin/bash
set -eu
root=$(dirname -- "$0")
IFS= read -r client < "$root/active-client"
[[ $client =~ ^sha256-[0-9a-f]{64}$ ]] || { echo 'Invalid DB client selection' >&2; exit 1; }
exec /bin/bash "$root/clients/$client/sync-db.sh" "$@"
BASH
	cat > "$staging/sync-db.ps1" <<'POWERSHELL'
#Requires -Version 5.1
$ErrorActionPreference = 'Stop'
$client = [IO.File]::ReadAllLines((Join-Path $PSScriptRoot 'active-client'))[0]
if ($client -cnotmatch '^sha256-[0-9a-f]{64}\z') { throw 'Invalid DB client selection' }
& (Join-Path $PSScriptRoot "clients/$client/sync-db.ps1") @args
exit $LASTEXITCODE
POWERSHELL
	# Keep the bootstrap independent of either version's command file. Windows
	# opens this launcher before PowerShell can select a client.
	printf '%s\r\n' '@echo off' 'setlocal' \
		'powershell.exe -NoLogo -NoProfile -NonInteractive -ExecutionPolicy Bypass -File "%~dp0sync-db.ps1" %*' \
		'exit /b %errorlevel%' > "$staging/sync-db.cmd"
	chmod +x "$staging/sync-db.sh" "$staging/post-checkout" "$staging/previous-handler"
}

# Only the first native install or an upgrade from a flat installation needs
# to replace launchers. Save the original files before touching any of them.
install_launchers() (
	local name
	local paths=(sync-db.sh sync-db.ps1 sync-db.cmd hooks/post-checkout)
	mkdir -p "$staging/hooks" "$staging/original/hooks"
	mv "$staging/post-checkout" "$staging/hooks/post-checkout"
	for name in "${paths[@]}"; do
		if [[ -f $runtime/$name ]]; then cp -p "$runtime/$name" "$staging/original/$name"; fi
	done
	undo_launchers() {
		local status=$?
		trap - EXIT HUP INT TERM
		if (( status != 0 )); then
			for name in "${paths[@]}"; do
				[[ ! -e $staging/$name ]] || continue
				if [[ -f $staging/original/$name ]]; then
					mv -f "$staging/original/$name" "$runtime/$name"
				else
					rm -f -- "$runtime/$name"
				fi
			done
			rm -f -- "$selection"
		fi
		exit "$status"
	}
	trap undo_launchers EXIT
	trap 'exit 1' HUP INT TERM
	# An old launcher ignores the selector. A new one must find it immediately.
	mv "$staging/active-client" "$selection"
	for name in "${paths[@]}"; do
		mv -f "$staging/$name" "$runtime/$name"
	done
)

read_selection() {
	local name
	{
		IFS= read -r active && IFS= read -r previous
	} < "$selection" || die 'Incomplete DB client selection'
	[[ $active =~ ^sha256-[0-9a-f]{64}$ && ( -z $previous || $previous =~ ^sha256-[0-9a-f]{64}$ ) ]] &&
		printf '%s\n%s\n' "$active" "$previous" | cmp -s - "$selection" || die 'Invalid DB client selection'
	for name in sync-db.sh sync-db.ps1 sync-db.cmd; do
		cmp -s "$staging/$name" "$runtime/$name" || die "Preserving modified launcher at $runtime/$name"
	done
	[[ -x $runtime/sync-db.sh && -x $hook ]] || die 'Missing executable checkout launcher'
}

configure_hook() {
	local setting scope configured preserve=false
	if setting=$(git config --show-scope --get core.hooksPath); then
		scope=${setting%%$'\t'*}
		configured=${setting#*$'\t'}
		if [[ $configured != "$hooks" ]]; then
			if [[ $scope != local || $configured != .githooks ]] || ! stock_att_hooks; then
				preserve=true
			fi
		fi
	else
		[[ $? = 1 ]] || die 'Could not read core.hooksPath'
		if has_other_hooks "$common/hooks"; then preserve=true; fi
	fi
	if has_other_hooks "$hooks"; then preserve=true; fi
	if $preserve; then
		printf 'Kept the existing Git hooks configuration. Call this handler with the original post-checkout arguments: %s\n' "$hook"
	elif [[ ${configured:-} != "$hooks" ]]; then
		git config --local core.hooksPath "$hooks"
		printf 'Enabled the checkout hook for this clone and its linked worktrees at %s.\n' "$hook"
	fi
}

manage_hook() (
	local action=$1 common runtime hooks hook clients selection staging name path
	local active= previous= candidate= legacy=false installed_handler= target_handler=post-checkout
	# Keep this order stable. It determines the local client fingerprint.
	local client_files=(fetch-db.sh install-hook.sh sync-db.cmd sync-db.ps1 sync-db.sh cache-db.sh)
	common=$(git rev-parse --path-format=absolute --git-common-dir)
	runtime=$common/att-db-sync
	hooks=$runtime/hooks
	hook=$hooks/post-checkout
	clients=$runtime/clients
	selection=$runtime/active-client
	for path in "$runtime" "$hooks" "$clients"; do
		[[ ! -L $path && ( ! -e $path || -d $path ) ]] || die "Invalid hook directory: $path"
	done
	for path in "$selection" "$hook" "$runtime"/sync-db.{sh,cmd,ps1}; do
		[[ ! -L $path && ( ! -e $path || -f $path ) ]] || die "Invalid installed path: $path"
	done

	if [[ $action = --check-hook ]]; then
		# Comparing clients must also work on a read-only checkout.
		staging=$(mktemp -d "${TMPDIR:-/tmp}/att-hook-XXXXXXXX")
	else
		[[ $action = --install-hook || -f $hook ]] || die 'No installed checkout hook. Run --install-hook first.'
		mkdir -p "$runtime"
		# Serialize writers across linked worktrees. The DB uses separate per-worktree locks.
		staging=$runtime/.hook-update
		mkdir "$staging" 2>/dev/null || die "Another hook operation is running or lock unavailable: $staging"
	fi
	trap 'rm -rf -- "$staging"' EXIT
	trap 'exit 1' HUP INT TERM
	write_launchers
	# Recognize only exact stock handlers, even when a selector exists.
	if [[ -f $hook ]]; then
		if cmp -s "$staging/post-checkout" "$hook"; then installed_handler=post-checkout
		elif cmp -s "$staging/previous-handler" "$hook"; then installed_handler=previous-handler
		fi
	fi
	if [[ -f $selection ]]; then
		[[ -n $installed_handler ]] || die "Missing or modified checkout handler at $hook"
		read_selection
	elif [[ -n $installed_handler ]]; then
		legacy=true
		active=$(client_key "$runtime" installed) || die 'Incomplete legacy native client'
	else
		# Recognize the two stock Python handlers, before and after the old
		# HEAD hint. Keep sync_db.py intact and preserve other hooks.
		if [[ -f $hook ]]; then
			case $(hook_digest "$hook") in
				dc64081038b30a3744b749b87ae1bca6c3ddc8eaf36a799bec85c6ae5e2a5009|\
				b204b1ff99f4f2ea845747b685b5a07beca8074e680df1a38776470d42e3622d) ;;
				*) die "Preserving custom hook at $hook" ;;
			esac
		fi
		for name in sync-db.sh sync-db.ps1 sync-db.cmd; do
			[[ ! -e $runtime/$name ]] || die "Preserving unmanaged file at $runtime/$name"
		done
	fi

	if [[ $action = --rollback-hook ]]; then
		[[ -n $previous ]] || die 'No previous native client available'
		verify_client "$previous" || die 'Previous client failed verification. Active client unchanged.'
		candidate=$previous
		# Pre-hint clients compare their stock hook byte for byte. Restore
		# that handler too, or their own --check-hook would report an edit.
		if grep -Fq 'ATT_DB_CHECKOUT_FROM' "$clients/$candidate/sync-db.sh"; then
			target_handler=post-checkout
		else
			[[ $? = 1 ]] || die 'Could not inspect the previous checkout client'
			target_handler=previous-handler
		fi
		# A damaged active version should not block recovery or become a rollback target.
		if ! verify_client "$active"; then active=; fi
	else
		candidate=$(client_key "$script_dir" source) || die 'Incomplete client source'
		if [[ -f $selection ]]; then
			verify_client "$active" || die "Installed client failed verification: $clients/$active"
			# A different marker alone must not displace the rollback target.
			if [[ $candidate != "$active" && $(client_key "$script_dir" source legacy-text) = "$active" ]]; then
				candidate=$active
			fi
		fi
		if [[ $action = --check-hook ]]; then
			if [[ -z $active ]]; then echo 'No native client installed. Run --install-hook.'; exit 2; fi
			if [[ $active != "$candidate" || $installed_handler != "$target_handler" || ! -f $selection ]]; then
				printf 'Installed client differs from this copy. Run --update-hook from the reviewed copy.\nInstalled: %s\nSource: %s\n' "$active" "$candidate"
				exit 2
			fi
			echo "Installed client matches the source. $active"
			if [[ -n $previous ]]; then
				if verify_client "$previous"; then echo "Previous client: $previous"
				else echo 'Warning: previous client failed verification. Rollback unavailable.' >&2; fi
			fi
			if [[ $(git config --get core.hooksPath || :) != "$hooks" ]]; then
				echo "Check that your custom post-checkout calls $hook."
			fi
			exit 0
		fi
		mkdir -p "$hooks" "$clients"
		if $legacy; then save_client "$runtime" "$active"; fi
		save_client "$script_dir" "$candidate"
	fi

	if [[ ! -f $selection || $candidate != "$active" ]]; then
		# The first line selects the running client, the second its rollback target.
		# One rename commits both on the same filesystem. Same-version updates
		# skip this step so they cannot displace the previous working client.
		printf '%s\n%s\n' "$candidate" "$active" > "$staging/active-client"
	fi
	if [[ ! -f $selection ]]; then
		install_launchers
	else
		# Only change an existing stock handler when crossing the old-HEAD
		# transition. Restore the original if the selection switch fails.
		if [[ $installed_handler != "$target_handler" ]]; then
			cp -p "$hook" "$staging/original-handler"
			mv -f "$staging/$target_handler" "$hook"
		fi
		if [[ -f $staging/active-client ]] && ! mv -f "$staging/active-client" "$selection"; then
			if [[ -f $staging/original-handler ]]; then mv -f "$staging/original-handler" "$hook"; fi
			die 'Could not activate the selected DB client'
		fi
	fi
	if [[ $action = --install-hook ]]; then configure_hook; fi
	echo "Active DB client: $candidate"
)
