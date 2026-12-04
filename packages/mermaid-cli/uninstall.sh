#!/usr/bin/env bash
# Mermaid CLI: renders Mermaid diagrams to SVG / PNG / PDF, locally.
set -euo pipefail

DOT_PACKAGE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOT_ROOT="$(cd "${DOT_PACKAGE_DIR}/../.." && pwd)"
source "${DOT_ROOT}/core/lib.sh"

_dot_title "mermaid-cli (uninstall)"

_dot_unlink "${DOT_PACKAGE_DIR}/config/skill" "${HOME}/.claude/skills/mermaid"
if command -v mise >/dev/null; then
    mise uninstall --all npm:@mermaid-js/mermaid-cli
fi
# The browsers puppeteer downloaded on install. Nothing else on the mac uses this
# cache: projects run in their devcontainers, and chrome-devtools-mcp drives the
# installed Chrome.
rm -rf "${HOME}/.cache/puppeteer"
_dot_unlink "${DOT_PACKAGE_DIR}/config/mise.toml" "${HOME}/.config/mise/conf.d/mermaid-cli.toml"

_dot_ok "mermaid-cli uninstalled"
