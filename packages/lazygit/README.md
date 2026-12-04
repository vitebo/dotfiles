# lazygit

Installs [lazygit](https://github.com/jesseduffield/lazygit), a terminal UI for git.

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
