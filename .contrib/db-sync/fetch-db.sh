#!/bin/bash
# Sourced by sync-db.sh. Keep network operations in the private staging directory.

db_valid_repo() {
    [[ $1 =~ ^[a-zA-Z0-9_-][a-zA-Z0-9._-]*/[a-zA-Z0-9._-]+$ && ${1#*/} != . && ${1#*/} != .. ]]
}

db_add_repo() {
    local repo=$1
    [[ -n $repo ]] || return 0
    db_valid_repo "$repo" || die "Invalid GitHub repository: $repo"
    case " ${repositories[*]-} " in
        *" $repo "*) return 0 ;;
    esac
    repositories+=("$repo")
}

db_remote_repo() {
    local url repo
    url=$(git remote get-url "$1" 2>/dev/null) || return 1
    # Called in a command substitution, so nocasematch stays local.
    shopt -s nocasematch
    [[ $url =~ ^((ssh://)?git@|https?://)?github\.com[:/]([^/]+/[^/]+)/?$ ]] || return 1
    repo=${BASH_REMATCH[3]}
    repo=${repo%.[gG][iI][tT]}
    db_valid_repo "$repo" || return 1
    printf '%s\n' "$repo"
}

db_repositories() {
    local remote repo
    repositories=()
    db_valid_repo "$release_repo" || die "Invalid release repository: $release_repo"
    db_add_repo "$requested_repo"
    [[ -z $requested_run ]] || return 0
    db_add_repo "${ATT_DB_REPOSITORY:-}"
    for remote in origin upstream; do
        if repo=$(db_remote_repo "$remote"); then
            db_add_repo "$repo"
        fi
    done
    db_add_repo ATTWoWAddon/AllTheThings
}

db_compat_oid() {
    local alias
    [[ $object_format == sha256 ]] || return 1
    [[ $(git config --local --get extensions.compatObjectFormat) == sha1 ]] || return 1
    alias=$(git rev-parse --output-object-format=sha1 --verify "$commit" 2>/dev/null) || return 1
    [[ $alias =~ ^[0-9a-f]{40}$ ]] || return 1
    [[ $(git rev-parse --output-object-format=storage --verify "$alias" 2>/dev/null) == "$commit" ]] || return 1
    printf '%s\n' "$alias"
}

db_public_file() {
    curl --disable --fail --silent --location --proto '=https' --proto-redir '=https' \
        --connect-timeout 12 --max-time 90 --output "$2" "$1"
}

db_release() {
    local repo=$1 tag=$2 key=$3 url
    url="https://github.com/$repo/releases/download/$tag/db-$key"
    # A missing manifest must not leave a ZIP for a later legacy Actions sync.
    db_public_file "$url.zip" "$tmp/public.zip" || return 1
    db_public_file "$url.$file_hash_algorithm" "$tmp/manifest" || return 1
    mv "$tmp/public.zip" "$tmp/bundle.zip" || die "Cannot stage the DB archive"
    channel=release
    repository=$repo
    release_tag=$tag
}

db_trusted_run() {
    local repo=$1 id=$2 oid=$3 explicit=false eligible
    [[ $id =~ ^[1-9][0-9]*$ ]] || return 1
    [[ -z $requested_run ]] || explicit=true
    # Only a master dispatch can build an ancestor instead of the run's HEAD.
    # PR previews and incomplete runs require an explicit run ID.
    eligible=$(gh api "repos/$repo/actions/runs/$id" --jq "
        .path == \".github/workflows/ParserDistribution.yml\" and
        ($explicit or .conclusion == \"success\") and (
            (.event == \"workflow_dispatch\" and .head_branch == \"master\") or
            (.event == \"push\" and .head_sha == \"$oid\" and
                (.head_branch == \"master\" or .head_branch == \"CI-test\")) or
            ($explicit and .event == \"workflow_dispatch\" and .head_sha == \"$oid\") or
            ($explicit and .event == \"pull_request\" and
                (.head_sha == \"$oid\" or any(.pull_requests[]?; .head.sha == \"$oid\")))
        )" 2>/dev/null) || return 1
    [[ $eligible == true ]]
}

db_find_bundle() {
    local repo=$1 name=$2 oid=$3 ids id
    if [[ -n $requested_run ]]; then
        ids=$requested_run
    else
        ids=$(gh api "repos/$repo/actions/artifacts?name=$name&per_page=100" --jq "
            .artifacts | sort_by(.updated_at) | reverse | .[] |
            select(.name == \"$name\" and (.expired | not)) | .workflow_run.id" 2>/dev/null) || return 1
    fi
    while IFS= read -r id; do
        db_trusted_run "$repo" "$id" "$oid" || continue
        if [[ -n $requested_run && -n $compat_oid ]]; then
            # A backfill may contain only the compatibility ID.
            [[ $(gh api "repos/$repo/actions/runs/$id/artifacts?name=$name" --jq "
                any(.artifacts[]; .name == \"$name\" and (.expired | not))") == true ]] || continue
        fi
        run_id=$id
        return 0
    done <<< "$ids"
    return 1
}

db_find_legacy_run() {
    local repo=$1 oid=$2 ids id names
    ids=$(gh run list --repo "$repo" --workflow Parser.yml --commit "$oid" \
        --event push --status success --limit 20 --json databaseId,headSha,createdAt \
        --jq "sort_by(.createdAt) | reverse | .[] | select(.headSha == \"$oid\") | .databaseId" \
        2>/dev/null) || return 1
    while IFS= read -r id; do
        [[ $id =~ ^[1-9][0-9]*$ ]] || continue
        names=$(gh api "repos/$repo/actions/runs/$id/artifacts?per_page=100" --jq \
            '.artifacts[] | select(.expired | not) | .name' 2>/dev/null) || continue
        if grep -Fxq "db-$oid" <<< "$names" && grep -Fxq "db-$oid-checksums" <<< "$names"; then
            run_id=$id
            return 0
        fi
    done <<< "$ids"
    return 1
}

db_download_artifact() {
    gh run download "$2" --repo "$1" --name "$3" --dir "$4"
}

db_unique_file() {
    local path match=
    find "$1" -type f -name "$2" -print0 > "$tmp/artifact-paths" || return 1
    while IFS= read -r -d '' path; do
        [[ -z $match ]] || return 1
        match=$path
    done < "$tmp/artifact-paths"
    [[ -n $match ]] && mv -f "$match" "$3"
}

db_fetch_actions() {
    local key=$1 oid=${1#*-} repo
    for repo in "${repositories[@]}"; do
        db_find_bundle "$repo" "db-bundle-$key" "$oid" || continue
        db_download_artifact "$repo" "$run_id" "db-bundle-$key" "$tmp/actions-$key" || return 1
        db_unique_file "$tmp/actions-$key" "db-$key.zip" "$tmp/bundle.zip" &&
            db_unique_file "$tmp/actions-$key" "db-$key.$file_hash_algorithm" "$tmp/manifest" ||
            die "Actions bundle for $key is incomplete or ambiguous"
        channel=actions
        repository=$repo
        return 0
    done
    [[ -z $requested_run ]] || return 1
    for repo in "${repositories[@]}"; do
        db_find_legacy_run "$repo" "$oid" || continue
        # Isolate partial transfers from the next Git object format or cache.
        db_download_artifact "$repo" "$run_id" "db-$oid" "$tmp/legacy-$key" || return 1
        db_download_artifact "$repo" "$run_id" "db-$oid-checksums" "$tmp/checksums-$key" || return 1
        db_unique_file "$tmp/checksums-$key" "db.$file_hash_algorithm" "$tmp/manifest" ||
            die "Legacy Actions checksums for $oid are incomplete or ambiguous"
        mv "$tmp/legacy-$key" "$tmp/downloaded" || die "Cannot stage the legacy DB"
        channel=actions-legacy
        repository=$repo
        return 0
    done
    return 1
}

fetch_db() {
    local week repo key compat_oid
    local -x GH_HOST=github.com
    local keys=("$object_format-$commit")
    channel= repository= run_id= release_tag=
    compat_oid=$(db_compat_oid) || compat_oid=
    [[ -z $compat_oid ]] || keys+=("sha1-$compat_oid")

    if [[ $source_mode == release || $source_mode == auto ]]; then
        # Let Git format the UTC committer date on both BSD and GNU systems.
        week=$(TZ=UTC0 git show -s --no-show-signature --no-notes --date=format-local:db-%G-W%V \
            --format=%cd "$commit") || die "Cannot determine the weekly release tag"
        [[ $week =~ ^db-[0-9]{4}-W[0-9]{2}$ ]] || die "Invalid weekly release tag: $week"
        for key in "${keys[@]}"; do
            artifact_object_format=${key%%-*}
            artifact_commit=${key#*-}
            if db_release "$release_repo" "$week" "$key" ||
                db_release "$release_repo" "db-$artifact_commit" "$key"; then
                return 0
            fi
            for repo in "${repositories[@]}"; do
                if db_release "$repo" db-artifacts "$key"; then
                    return 0
                fi
                if [[ $artifact_object_format == sha1 ]] && db_release "$repo" db-artifacts "$artifact_commit"; then
                    return 0
                fi
            done
        done
    fi

    if [[ $source_mode == actions || $source_mode == auto ]] && gh auth token --hostname github.com >/dev/null 2>&1; then
        for key in "${keys[@]}"; do
            artifact_object_format=${key%%-*}
            artifact_commit=${key#*-}
            if db_fetch_actions "$key"; then
                return 0
            fi
        done
    fi
    [[ $source_mode == auto ]] && return 1
    die "No $source_mode artifact is available for ${commit:0:12}. Retry later or use --source repo."
}

previous_manifest() {
    # Old sync records predate per-file hashes. Only the recorded source is evidence.
    local -x GH_HOST=github.com
    local oid=${old_artifact_commit:-$old_commit} fmt=${old_artifact_object_format:-$old_git_object_format}
    local tag=${old_release_tag:-db-artifacts} dest="$tmp/previous.manifest" dir="$tmp/prior" url
    db_valid_repo "$old_repository" || return 1
    [[ $fmt-$oid =~ ^(sha1-[0-9a-f]{40}|sha256-[0-9a-f]{64})$ ]] || return 1
    case "$old_channel" in
        release)
            [[ $tag == db-artifacts || $tag == "db-$oid" || $tag =~ ^db-[0-9]{4}-W(0[1-9]|[1-4][0-9]|5[0-3])$ ]] || return 1
            url="https://github.com/$old_repository/releases/download/$tag"
            db_public_file "$url/db-$fmt-$oid.$file_hash_algorithm" "$dest" && return 0
            [[ $tag == db-artifacts && $fmt == sha1 ]] && db_public_file "$url/db-$oid.$file_hash_algorithm" "$dest"
            ;;
        actions|actions-legacy)
            [[ $old_run_id =~ ^[1-9][0-9]*$ ]] || return 1
            gh auth token --hostname github.com >/dev/null 2>&1 || return 1
            if [[ $old_channel == actions-legacy ]]; then
                db_download_artifact "$old_repository" "$old_run_id" "db-$oid-checksums" "$dir" &&
                    db_unique_file "$dir" "db.$file_hash_algorithm" "$dest"
            else
                db_download_artifact "$old_repository" "$old_run_id" "db-bundle-$fmt-$oid" "$dir" &&
                    db_unique_file "$dir" "db-$fmt-$oid.$file_hash_algorithm" "$dest"
            fi
            ;;
        *) return 1 ;;
    esac
}
