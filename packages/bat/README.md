# bat

Installs [bat](https://github.com/sharkdp/bat), a `cat` clone with syntax
highlighting and git integration.

- `~/.config/bat/config` -> `config/config`: bat's default config
  (`bat --generate-config-file`), plus the theme: Catppuccin Latte on a light
  terminal, Mocha on a dark one (bat asks the terminal each run; Mocha when it
  can't). These are bat's built-in Catppuccin themes, which are the official
  [port](https://github.com/catppuccin/bat) (bat bundles its files unchanged since
  0.26), so nothing is vendored here. Older bats (eg an old apt one) don't have
  them.
- `~/.config/zsh/28-bat.zsh` -> `config/28-bat.zsh`:
  - `bat` alias to `batcat` on Debian/Ubuntu, where the binary is renamed;
  - colored man pages (`MANPAGER` through bat).

