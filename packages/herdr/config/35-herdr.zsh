# herdr workspaces from the shell: hw / hwprune for git worktrees, hz for the
# directories zoxide knows.

(( $+commands[herdr] && $+commands[jq] )) || return 0

# hw [path]: herdr workspace for an existing git worktree (default: current directory)
hw() {
    local dir="${${1:-.}:A}" common
    common="$(git -C "${dir}" rev-parse --path-format=absolute --git-common-dir)" || return 1
    herdr worktree open --cwd "${common:h}" --path "${dir}" --label "${dir:t}" --focus >/dev/null
}

# hwprune: close the herdr workspaces whose git worktree no longer exists
hwprune() {
    local id dir
    herdr workspace list \
        | jq -r '.result.workspaces[] | select(.worktree.is_linked_worktree) | [.workspace_id, .worktree.checkout_path] | @tsv' \
        | while IFS=$'\t' read -r id dir; do
            [[ -d "${dir}" ]] || herdr workspace close "${id}" >/dev/null
        done
}

(( $+commands[zoxide] )) || return 0

# hz <query>: herdr workspace for the directory zoxide (packages/zoxide) finds for
# the query, labelled after it; goes back to it if it already exists. Outside herdr
# it then attaches; when herdr isn't running, it starts herdr in that directory.
hz() {
    local dir name workspaces id
    dir="$(zoxide query -- "$@")" || return 1
    name="${dir:t}"

    if ! workspaces="$(herdr workspace list 2>/dev/null)"; then
        [[ "${HERDR_ENV:-}" == 1 ]] && return 1
        (cd "${dir}" && herdr)
        return
    fi

    id="$(jq -r --arg name "${name}" \
        'first(.result.workspaces[] | select(.label == $name) | .workspace_id) // empty' \
        <<< "${workspaces}")"
    if [[ -n "${id}" ]]; then
        herdr workspace focus "${id}" >/dev/null
    else
        herdr workspace create --cwd "${dir}" --label "${name}" --focus >/dev/null
    fi

    [[ "${HERDR_ENV:-}" == 1 ]] || herdr
}
