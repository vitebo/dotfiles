# mise

Installs [mise](https://mise.jdx.dev), a runtime / tool version manager, and the
global tools from its config.

## Usage

```sh
mise ls                  # tools installed, and which config asks for each
mise use node@20         # pin a version for this project (writes its mise.toml)
mise install             # install what the current project asks for
mise outdated            # what has a newer version
mise upgrade node        # update the global Node.js, within 22.x
mise exec node@20 -- node -v   # run once with another version
mise doctor              # when something isn't found
```

Going into a project's folder switches to its versions by itself. `mise use -g
<tool>@<version>` edits the versioned global config.

## Config

- `~/.config/mise/config.toml` -> `config/config.toml`: global tools. Node.js 22
  (latest 22.x) is the default `node` / `npm`. Projects can pin other versions
  (`mise.toml`, `.tool-versions`, `.nvmrc`...).
- `install.sh` runs `mise install`, so the global tools are installed.
- oh-my-zsh's `mise` plugin ([oh-my-zsh](../oh-my-zsh)) runs
  `mise activate zsh` (puts the right versions in PATH) and sets up completion,
  when mise is installed.
- mac only: inside devcontainers, each project installs its runtimes from its own
  `devcontainer.json`.
