#!/usr/bin/env bash
# Grafana Kiosk: shows a Grafana dashboard or playlist in Chrome, full screen.
set -euo pipefail

DOT_PACKAGE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOT_ROOT="$(cd "${DOT_PACKAGE_DIR}/../.." && pwd)"
source "${DOT_ROOT}/core/lib.sh"

_dot_title "grafana-kiosk (uninstall)"

if command -v mise >/dev/null; then
    mise uninstall --all github:grafana/grafana-kiosk
fi
_dot_unlink "${DOT_PACKAGE_DIR}/config/mise.toml" "${HOME}/.config/mise/conf.d/grafana-kiosk.toml"

_dot_ok "grafana-kiosk uninstalled"
