#!/usr/bin/env bash
# Mermaid CLI: renders Mermaid diagrams to SVG / PNG / PDF, locally.
set -euo pipefail

DOT_PACKAGE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOT_ROOT="$(cd "${DOT_PACKAGE_DIR}/../.." && pwd)"
source "${DOT_ROOT}/core/lib.sh"

_dot_title "mermaid-cli"
_dot_require mise

_dot_link "${DOT_PACKAGE_DIR}/config/mise.toml" "${HOME}/.config/mise/conf.d/mermaid-cli.toml"

# Installs the CLI declared above; already installed versions are skipped.
mise install --yes

# The headless Chrome mmdc renders with, into ~/.cache/puppeteer, with the CLI of
# the puppeteer mmdc uses (so the build it pins); skipped when it's there. Not
# puppeteer's install script: mise reuses a package's build from its cache on a
# reinstall without running the script again, so the browser wouldn't come back
# after an uninstall.
mmdc_dir="$(mise where npm:@mermaid-js/mermaid-cli)/node_modules/@mermaid-js/mermaid-cli"
puppeteer_cli="$(cd "${mmdc_dir}" && mise exec -- node -p 'require.resolve("puppeteer/lib/cjs/puppeteer/node/cli.js")')"
mise exec -- node "${puppeteer_cli}" browsers install chrome-headless-shell

# Claude Code skill `mermaid` (config/skill): picks the diagram type with you, keeps
# diagrams small and checks each one with mmdc. The whole folder is linked (Claude
# Code reads a skill from a linked folder); ~/.claude/skills stays a real folder,
# so a machine can add its own skills next to it.
_dot_link "${DOT_PACKAGE_DIR}/config/skill" "${HOME}/.claude/skills/mermaid"

_dot_ok "mermaid-cli installed"
