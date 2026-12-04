#!/usr/bin/env bash
# tmux: terminal multiplexer.
set -euo pipefail

DOT_PACKAGE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOT_ROOT="$(cd "${DOT_PACKAGE_DIR}/../.." && pwd)"
source "${DOT_ROOT}/core/lib.sh"

_dot_title "tmux"
_dot_require git
_dot_select_package_manager || true
_dot_install_with_package_manager "${DOT_PACKAGE_DIR}"

_dot_link "${DOT_PACKAGE_DIR}/config/tmux.conf" "${HOME}/.config/tmux/tmux.conf"
_dot_link "${DOT_PACKAGE_DIR}/config/status-line.conf" "${HOME}/.config/tmux/status-line.conf"
_dot_link "${DOT_PACKAGE_DIR}/config/catppuccin.conf" "${HOME}/.config/tmux/catppuccin.conf"
_dot_link "${DOT_PACKAGE_DIR}/config/claude-agents.sh" "${HOME}/.config/tmux/claude-agents.sh"
_dot_link "${DOT_PACKAGE_DIR}/config/pane-labels.sh" "${HOME}/.config/tmux/pane-labels.sh"
_dot_link_zsh "${DOT_PACKAGE_DIR}/config/34-tmux.zsh"
# Claude Code hook marking the pane's Claude state, called by ~/.claude/settings.json
# (packages/claude-code) only when this file exists.
_dot_link "${DOT_PACKAGE_DIR}/config/claude-hook.sh" "${HOME}/.claude/hooks/tmux-agent-state.sh"

# Plugins: every `@plugin "<owner>/<repo>[#<tag>]"` in tmux.conf (TPM included) is
# cloned into ~/.local/share/tmux/plugins/<repo> when missing, at that tag when
# there is one, where TPM loads them. Not TPM's install_plugins, which needs a tmux
# server running this config.
plugins_dir="${HOME}/.local/share/tmux/plugins"
for plugin in $(sed -n 's/^set-option -g @plugin "\(.*\)"$/\1/p' "${DOT_PACKAGE_DIR}/config/tmux.conf"); do
    repo="${plugin%%#*}"
    if [ ! -d "${plugins_dir}/${repo#*/}" ]; then
        if [ "${repo}" = "${plugin}" ]; then
            git clone --quiet --depth 1 "https://github.com/${repo}" "${plugins_dir}/${repo#*/}"
        else
            git -c advice.detachedHead=false clone --quiet --depth 1 --branch "${plugin#*#}" \
                "https://github.com/${repo}" "${plugins_dir}/${repo#*/}"
        fi
    fi
done

_dot_ok "tmux installed"
