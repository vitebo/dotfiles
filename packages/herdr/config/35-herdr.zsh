# hz <query>: herdr workspace for the directory zoxide (packages/zoxide) finds for
# the query, labelled after it; goes back to it if it already exists. Outside herdr
# it then attaches; when herdr isn't running, it starts herdr in that directory.

(( $+commands[herdr] && $+commands[zoxide] && $+commands[jq] )) || return 0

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
