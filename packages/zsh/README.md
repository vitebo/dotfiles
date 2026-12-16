# zsh

The shell itself and its loader; the shell setup (prompt, completion, history,
aliases...) comes from [oh-my-zsh](../oh-my-zsh).

## Usage

```sh
exec zsh               # reload the config in this terminal
nvim ~/.zshrc.local    # this machine's aliases, functions and env vars
```

`~/.zshrc.local` is loaded last, so it can use and replace anything from the packages.
The shortcuts and aliases are in [oh-my-zsh](../oh-my-zsh).

## Config

- Installs zsh on linux (`_apt.sh`); on mac the system zsh is used.
- `~/.zshrc` -> `config/zshrc`, which loads `~/.config/zsh/<NN>-<name>.zsh`
  (snippets linked by each package with `_dot_link_zsh`, sorted by their `NN`) and,
  last, `~/.zshrc.local`.
- On linux, sets zsh as the default shell (`chsh`).
- `~/.config/zsh/10-xdg.zsh` -> `config/10-xdg.zsh`: `XDG_CONFIG_HOME=~/.config`, so
  XDG tools use `~/.config` on macOS too (instead of `~/Library/Application Support`).

Machine specific config goes in `~/.zshrc.local` (out of the repo).
