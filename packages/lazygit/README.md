# lazygit

Installs [lazygit](https://github.com/jesseduffield/lazygit), a terminal UI for git.

## Usage

Run `lg` in a repo (`prefix alt+g` in [herdr](../herdr)). Left, the panels; right, the
selected item's diff.

| Keys | Action |
| --- | --- |
| `1` … `5` (or `h` / `l`), `j` / `k` | go to a panel: status, files, branches, commits, stash; move in it |
| `space` | stage / unstage the file; on a branch, check it out |
| `a` | stage / unstage everything |
| `enter` | go into it: a file's lines (`space` stages them), a commit's files |
| `c` / `A` | commit / amend the last commit with what's staged |
| `p` / `P` | pull / push |
| `n` | new branch (branches panel) |
| `e` | edit the file in nvim |
| `d` | discard a file's changes, delete a branch, drop a commit (asks first) |
| `s` | stash all changes (files panel) |
| `r` / `M` | rebase onto / merge the selected branch (branches panel) |
| `i`, then `s` / `f` / `ctrl+j` / `ctrl+k` | interactive rebase: squash, fixup, move (commits panel) |
| `z` | undo the last git action |
| `?` / `esc` / `q` | keys of this panel / back / quit |

A usual commit: `lg`, `2`, `space` on each file, `c`, type the message, `enter`, `P`.

## Config

- `~/.config/lazygit/config.yml` -> `config/config.yml`: only our changes;
  lazygit's defaults apply for the rest (`lazygit --config` prints them).
- `~/.config/zsh/41-lazygit.zsh` -> `config/41-lazygit.zsh`: `lg` alias.
- mac only: git runs on the host (the project folder is shared with devcontainers).

## Integrations

- [git-delta](../git-delta): diffs rendered by delta. `config/delta.yml`
  is merged on top of `config.yml` through `LG_CONFIG_FILE`, only when delta is
  installed.
- [neovim](../neovim): files open in `$EDITOR` (nvim), no config needed.

Colors: the official [Catppuccin port](https://github.com/catppuccin/lazygit) (mauve
accent), Latte under `gui.lightTheme` and Mocha under `gui.darkTheme` in
`config.yml`, with the port's values unchanged (MIT). lazygit picks one by asking
the terminal for its background (`colorScheme: auto`, the default; dark when the
terminal doesn't answer); it also asks for the terminal's light / dark change
reports (mode 2031). Needs lazygit 0.66 or later.

Prerequisites:

- [git](../git)
