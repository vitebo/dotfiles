# mermaid-cli

Installs the [Mermaid CLI](https://github.com/mermaid-js/mermaid-cli) (`mmdc`):
renders [Mermaid](https://mermaid.js.org) diagrams (flowcharts, sequence diagrams,
ER diagrams...) to SVG, PNG or PDF, on the machine. Claude Code runs it to check
that a diagram it wrote renders, and to turn it into an image.

```sh
mmdc -i diagram.mmd -o diagram.svg     # or .png / .pdf; -t dark for the dark theme
mmdc -i notes.md -o notes.out.md       # renders each ```mermaid block of a Markdown file
```

- `~/.config/mise/conf.d/mermaid-cli.toml` -> `config/mise.toml`: the CLI as a mise
  tool (`npm:@mermaid-js/mermaid-cli`), installed by `install.sh` with mise's
  Node.js and kept across Node.js upgrades.
- Pinned to 11.15.0, the last release on puppeteer 24: puppeteer 25 depends on
  chromium-bidi releases published without provenance, which mise's npm trust
  policy refuses. Move to a newer release once `mise install` accepts it; the
  policy is never bypassed for one package.
- `allow_builds = ["puppeteer"]`: mise runs no npm install scripts unless the
  package is allowed. Puppeteer's downloads the headless Chrome that `mmdc` renders
  with, about 530 MB, into `~/.cache/puppeteer`; `uninstall.sh` removes it (nothing
  else on the mac uses it).
- Needs mise 2026.12 or newer: older releases can't reach Sigstore to verify the
  packages' provenance, so the install fails.
- Diagrams keep Mermaid's own themes: Catppuccin has no Mermaid port, and the
  output is an image for documents, not part of the terminal.
- mac only: in a devcontainer, a project that renders diagrams installs the CLI
  from its own `devcontainer.json`.

## Why not the Mermaid MCP server

[Mermaid's MCP server](https://mermaid.ai/docs/ai/mcp-server) runs at
`https://mcp.mermaid.ai/mcp`: it needs a Mermaid account, and it sends every
diagram to mermaid.ai. Diagrams describe the code and systems they come from, so
this repo doesn't register it in Claude Code on every machine; the local CLI
renders the same diagrams without sending them anywhere.

On a personal machine it can be added to Claude Desktop by hand: Settings →
Connectors → Add custom connector, URL `https://mcp.mermaid.ai/mcp`, then log in
with the Mermaid account. Not on the work machine.

Prerequisites: [mise](../mise).
