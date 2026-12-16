# mermaid-cli

Installs the [Mermaid CLI](https://github.com/mermaid-js/mermaid-cli) (`mmdc`):
renders [Mermaid](https://mermaid.js.org) diagrams (flowcharts, sequence diagrams,
ER diagrams...) to SVG, PNG or PDF, on the machine. Claude Code uses it through
the `mermaid` skill below.

## Usage

```sh
mmdc -i diagram.mmd -o diagram.svg     # or .png / .pdf; -t dark for the dark theme
mmdc -i notes.md -o notes.out.md       # renders each ```mermaid block of a Markdown file
```

Or ask Claude Code, eg "draw the login flow" (or `/mermaid`): it picks a type with you,
draws it and checks it with `mmdc`.

## Config

- `~/.config/mise/conf.d/mermaid-cli.toml` -> `config/mise.toml`: the CLI as a mise
  tool (`npm:@mermaid-js/mermaid-cli`), installed by `install.sh` with mise's
  Node.js and kept across Node.js upgrades.
- Pinned to 11.15.0, the last release on puppeteer 24: puppeteer 25 depends on
  chromium-bidi releases published without provenance, which mise's npm trust
  policy refuses. Move to a newer release once `mise install` accepts it; the
  policy is never bypassed for one package.
- The headless Chrome `mmdc` renders with (`chrome-headless-shell`, about 190 MB)
  goes to `~/.cache/puppeteer`, downloaded by `install.sh` with puppeteer's own CLI
  (`puppeteer browsers install`), at the build that puppeteer release pins.
  Puppeteer's install script would do it, but mise runs it only once: on a
  reinstall it reuses the package's build from its cache, and the browser, outside
  the package, wouldn't come back after an uninstall. So no `allow_builds`: no npm
  install script runs. `uninstall.sh` removes the browser (nothing else on the mac
  uses it).
- Needs mise 2026.12 or newer: older releases can't reach Sigstore to verify the
  packages' provenance, so the install fails.
- Diagrams keep Mermaid's own themes: Catppuccin has no Mermaid port, and the
  output is an image for documents, not part of the terminal.
- mac only: in a devcontainer, a project that renders diagrams installs the CLI
  from its own `devcontainer.json`.

## Claude Code skill

`~/.claude/skills/mermaid` -> `config/skill`: the `mermaid` skill, used when you
ask Claude Code for a diagram (or with `/mermaid`). The whole folder is linked;
`~/.claude/skills` stays a real folder, for skills a machine adds itself.

- Small diagrams: each answers one question, the one you asked, within a size
  budget per type; the rest is left out, grouped or split, and Claude says what.
- You pick the type: Claude weighs every Mermaid type (`SKILL.md`'s table) and asks
  which one to draw, its recommendation first.
- Tied to `mmdc`: every diagram goes through `check.sh` before you get it, and
  Claude looks at the PNG it renders. Without `mmdc`, the skill stops instead of
  handing over an unchecked diagram.
- `check.sh <diagram.mmd | doc.md | ->` renders to SVG and PNG in a temporary
  folder and fails on mmdc's errors and on Mermaid's error diagram, which mmdc
  renders with exit 0 for some mistakes (eg `architecture-beta`, `pie`).
- `SKILL.md` lists the syntax mistakes that break a render or silently draw
  something else; `types.md` has each type's syntax, budget and an example. Every
  rule and example was checked with this `mmdc`: after a Mermaid upgrade, run
  `bash config/skill/check.sh config/skill/types.md` and look at the renders.

## Why not the Mermaid MCP server or API skill

[Mermaid's MCP server](https://mermaid.ai/docs/ai/mcp-server) runs at
`https://mcp.mermaid.ai/mcp`: it needs a Mermaid account, and it sends every
diagram to mermaid.ai. Diagrams describe the code and systems they come from, so
this repo doesn't register it in Claude Code on every machine; the local CLI
renders the same diagrams without sending them anywhere.

On a personal machine it can be added to Claude Desktop by hand: Settings →
Connectors → Add custom connector, URL `https://mcp.mermaid.ai/mcp`, then log in
with the Mermaid account. Not on the work machine.

Mermaid's own [`mermaid-api` skill](https://mermaid.ai/docs/guides/mermaid-api-skill)
has no guidance on drawing diagrams: it teaches the agent to call their paid API
(`api.mermaid.ai`, with an API key) to validate and render, sending the diagram
there. The local skill above covers validating and rendering with `mmdc`.

Prerequisites: [mise](../mise).
