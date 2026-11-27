#!/usr/bin/env bash
# Grafana Kiosk: shows a Grafana dashboard or playlist in Chrome, full screen.
set -euo pipefail

DOT_PACKAGE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOT_ROOT="$(cd "${DOT_PACKAGE_DIR}/../.." && pwd)"
source "${DOT_ROOT}/core/lib.sh"

_dot_title "grafana-kiosk"
_dot_require mise

_dot_link "${DOT_PACKAGE_DIR}/config/mise.toml" "${HOME}/.config/mise/conf.d/grafana-kiosk.toml"

# Installs the tool declared above; already installed versions are skipped.
mise install --yes

_dot_ok "grafana-kiosk installed"
