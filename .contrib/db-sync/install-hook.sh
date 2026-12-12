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

install_hook() (
    local common runtime hooks hook staging name setting scope configured
    local preserve=false
    common=$(git rev-parse --path-format=absolute --git-common-dir)
    runtime=$common/att-db-sync
    hooks=$runtime/hooks
    hook=$hooks/post-checkout
    [[ ! -L $runtime && ! -L $hooks && ! -L $hook ]] || die 'Refusing to install through a symbolic link'
    mkdir -p "$hooks"
    staging=$(mktemp -d "$runtime/.install-XXXXXXXX")
    trap 'rm -rf -- "$staging"' EXIT
    cat > "$staging/post-checkout" <<'HOOK'
#!/bin/sh
# AllTheThings DB sync
[ "$3" = 1 ] || exit 0
/bin/bash "$(dirname "$0")/../sync-db.sh" || :
HOOK
    if [[ -e $hook ]] && ! cmp -s "$staging/post-checkout" "$hook"; then
        # The original Python launcher has a fixed digest. Preserve local edits.
        [[ -f $hook && $(hook_digest "$hook") = dc64081038b30a3744b749b87ae1bca6c3ddc8eaf36a799bec85c6ae5e2a5009 ]] ||
            die "Preserving custom hook at $hook"
    fi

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

    local files=(cache-db.sh fetch-db.sh install-hook.sh sync-db.ps1 sync-db.cmd sync-db.sh)
    for name in "${files[@]}"; do
        [[ ! -L $runtime/$name && ! -d $runtime/$name ]] || die "Invalid installed path: $runtime/$name"
        if [[ ! -e $hook && -e $runtime/$name ]] && ! cmp -s "$script_dir/$name" "$runtime/$name"; then
            die "Preserving unmanaged file at $runtime/$name"
        fi
        cp "$script_dir/$name" "$staging/$name"
    done
    chmod +x "$staging/sync-db.sh" "$staging/post-checkout"
    for name in "${files[@]}"; do
        mv -f "$staging/$name" "$runtime/$name"
    done
    mv -f "$staging/post-checkout" "$hook"

    if $preserve; then
        printf 'Kept the existing Git hooks configuration. Call this handler with the original post-checkout arguments: %s\n' "$hook"
    elif [[ ${configured:-} = "$hooks" ]]; then
        printf 'Updated the installed checkout hook at %s.\n' "$hook"
    else
        git config --local core.hooksPath "$hooks"
        printf 'Enabled the checkout hook for this clone and its linked worktrees at %s.\n' "$hook"
    fi
)
