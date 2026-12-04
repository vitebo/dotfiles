#!/usr/bin/env bash
# Ghostty: terminal emulator.
set -euo pipefail

DOT_PACKAGE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOT_ROOT="$(cd "${DOT_PACKAGE_DIR}/../.." && pwd)"
source "${DOT_ROOT}/core/lib.sh"

_dot_title "ghostty (uninstall)"

for flavor in mocha latte; do
    _dot_unlink "${DOT_PACKAGE_DIR}/config/themes/catppuccin-${flavor}.conf" \
        "${HOME}/.config/ghostty/themes/catppuccin-${flavor}.conf"
done
_dot_unlink "${DOT_PACKAGE_DIR}/config/config.ghostty" "${HOME}/.config/ghostty/config.ghostty"

_dot_select_package_manager || true
_dot_uninstall_with_package_manager "${DOT_PACKAGE_DIR}"

_dot_ok "ghostty uninstalled"
