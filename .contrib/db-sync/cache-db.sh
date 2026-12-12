# Sourced by sync-db.sh. The worktree lock covers both the install and this
# single cached download. Keep the archive outside db/ so checkout cannot
# turn a previously verified bundle into a mixture of two commits.
db_cache_root=${stamp%/*}/att-db-sync
db_cache=$db_cache_root/last-good

# Only called after both db/ and the worktree record have been committed.
# Stage beside the destination so renames work across filesystem boundaries.
save_db_cache() (
    local staging previous=$db_cache.previous
    [[ ! -L $db_cache_root && ! -L $db_cache && ! -L $previous ]] || return 1
    [[ ! -e $db_cache || -d $db_cache ]] || return 1
    [[ ! -e $previous || -d $previous ]] || return 1
    mkdir -p "$db_cache_root" || return 1
    staging=$(mktemp -d "$db_cache_root/.pending-XXXXXXXX") || return 1
    trap 'rm -rf -- "$staging"' EXIT
    cp "$stamp" "$staging/record.json" || return 1
    if [[ $channel == actions-legacy ]]; then
        # The original Parser artifact was an expanded directory. Avoid
        # requiring a ZIP writer just for these historical runs.
        cp -RP db "$staging/db" || return 1
        hash_tree "$staging/db" > "$tmp/saved" || return 1
        cmp -s "$tmp/new" "$tmp/saved" || return 1
    else
        cp "$tmp/bundle.zip" "$staging/db.zip" || return 1
    fi
    # A previous interruption can leave the old copy in the backup slot.
    if [[ -d $db_cache ]]; then
        rm -rf -- "$previous" || return 1
        mv "$db_cache" "$previous" || return 1
    fi
    if ! mv "$staging" "$db_cache"; then
        if [[ -d $previous && ! -e $db_cache ]]; then mv "$previous" "$db_cache"; fi
        return 1
    fi
    rm -rf -- "$previous"
)

cache_repository_allowed() (
    local name
    shopt -s nocasematch
    for name in "$release_repo" "${repositories[@]}"; do
        [[ $1 == "$name" ]] && return 0
    done
    return 1
)

# Reject an incomplete or modified cache and let the caller select Git.
# Keep archive checks and extraction inside this subshell, including die().
verify_db_cache() (
    local dir=$db_cache record kind repo run tag fmt oid
    [[ ! -L $db_cache_root && ! -L $dir ]] || return 1
    if [[ ! -e $dir ]]; then dir=$db_cache.previous; fi
    record=$dir/record.json
    [[ -d $dir && ! -L $dir && -f $record && ! -L $record ]] || return 1
    # Check all fields before decoding them as a single delimited line.
    jq -ers --arg algorithm "$file_hash_algorithm" '
        def oid($fmt; $id):
          ($id | type == "string") and
          (($fmt == "sha1" and ($id | test("^[a-f0-9]{40}$"))) or
           ($fmt == "sha256" and ($id | test("^[a-f0-9]{64}$"))));
        select(length == 1) | .[0] |
        select(length == 10 and has("run_id") and has("release_tag") and
               ([.repository,.commit,.artifact_commit,.release_tag] |
                all(. == null or (type == "string" and (test("[[:cntrl:]]") | not)))) and
               .file_hash_algorithm == $algorithm and
               oid(.git_object_format; .commit) and oid(.artifact_object_format; .artifact_commit) and
               (.commit == .artifact_commit or
                (.git_object_format == "sha256" and .artifact_object_format == "sha1")) and
               (.repository | test("^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$")) and
               (.files | type == "object" and length > 0)) |
        select(if .channel == "release" then
                   .run_id == null and (.release_tag == "db-artifacts" or
                   .release_tag == ("db-" + .artifact_commit) or
                   (.release_tag | test("^db-[0-9]{4}-W(0[1-9]|[1-4][0-9]|5[0-3])$")))
               else (.channel == "actions" or .channel == "actions-legacy") and
                   .release_tag == null and (.run_id | type == "number" and (tostring | test("^[1-9][0-9]*$")))
               end) |
        [.channel,.repository,.run_id,.release_tag,.artifact_object_format,.artifact_commit] | join("|")
    ' "$record" > "$tmp/cache-meta" || return 1
    IFS='|' read -r kind repo run tag fmt oid < "$tmp/cache-meta" || return 1
    cache_repository_allowed "$repo" || return 1
    jq -er --argjson width "$hash_width" '.files | to_entries[] |
        if (.key | test("[[:cntrl:]\\\\]")) then error("Invalid cached path")
        elif (.value | type != "string" or length != $width or (test("^[0-9a-f]+$") | not))
        then error("Invalid cached checksum")
        else .value + "  " + .key end' "$record" > "$tmp/cache-files" || return 1
    normalize_manifest "$tmp/cache-files" > "$tmp/expected" || return 1
    if [[ $kind == actions-legacy ]]; then
        [[ -d $dir/db && ! -L $dir/db ]] || return 1
        cp -RP "$dir/db" "$tmp/cached" || return 1
    else
        [[ -f $dir/db.zip && ! -L $dir/db.zip ]] || return 1
        unpack_bundle "$dir/db.zip" "$tmp/cached" || return 1
    fi
    hash_tree "$tmp/cached" > "$tmp/new" || return 1
    cmp -s "$tmp/expected" "$tmp/new"
)
