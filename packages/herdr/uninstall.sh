#!/usr/bin/env bash
# herdr: terminal multiplexer for coding agents.
set -euo pipefail

DOT_PACKAGE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOT_ROOT="$(cd "${DOT_PACKAGE_DIR}/../.." && pwd)"
source "${DOT_ROOT}/core/lib.sh"

_dot_title "herdr (uninstall)"

# Sessions, logs and snapshots (~/.config/herdr/sessions, ~/.local/state/herdr)
# are user state and stay.
_dot_unlink "${DOT_PACKAGE_DIR}/config/claude-rule.md" "${HOME}/.claude/rules/herdr.md"
_dot_unlink "${DOT_PACKAGE_DIR}/config/skill" "${HOME}/.claude/skills/herdr"
_dot_unlink "${DOT_PACKAGE_DIR}/config/claude-hook.sh" "${HOME}/.claude/hooks/herdr-agent-state.sh"
_dot_unlink_zsh "${DOT_PACKAGE_DIR}/config/35-herdr.zsh"
_dot_unlink "${DOT_PACKAGE_DIR}/config/config.toml" "${HOME}/.config/herdr/config.toml"

_dot_select_package_manager || true
_dot_uninstall_with_package_manager "${DOT_PACKAGE_DIR}"

_dot_ok "herdr uninstalled"
