#!/usr/bin/env bash
# herdr: terminal multiplexer for coding agents.
set -euo pipefail

DOT_PACKAGE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOT_ROOT="$(cd "${DOT_PACKAGE_DIR}/../.." && pwd)"
source "${DOT_ROOT}/core/lib.sh"

_dot_title "herdr"
_dot_select_package_manager || true
_dot_install_with_package_manager "${DOT_PACKAGE_DIR}"

# File by file: ~/.config/herdr also holds herdr's sessions and logs.
_dot_link "${DOT_PACKAGE_DIR}/config/config.toml" "${HOME}/.config/herdr/config.toml"
_dot_link_zsh "${DOT_PACKAGE_DIR}/config/35-herdr.zsh"
# Claude Code hook reporting each session to herdr, so it resumes it after a
# restart; called by ~/.claude/settings.json (packages/claude-code) only when this
# file exists.
_dot_link "${DOT_PACKAGE_DIR}/config/claude-hook.sh" "${HOME}/.claude/hooks/herdr-agent-state.sh"

_dot_ok "herdr installed"
