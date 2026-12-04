#!/usr/bin/env bash
# Mermaid CLI: renders Mermaid diagrams to SVG / PNG / PDF, locally.
set -euo pipefail

DOT_PACKAGE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOT_ROOT="$(cd "${DOT_PACKAGE_DIR}/../.." && pwd)"
source "${DOT_ROOT}/core/lib.sh"

_dot_title "mermaid-cli"
_dot_require mise

_dot_link "${DOT_PACKAGE_DIR}/config/mise.toml" "${HOME}/.config/mise/conf.d/mermaid-cli.toml"

# Installs the CLI declared above; already installed versions are skipped. Its
# puppeteer downloads the browser into ~/.cache/puppeteer.
mise install --yes

_dot_ok "mermaid-cli installed"
