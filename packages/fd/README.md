# fd

Installs [fd](https://github.com/sharkdp/fd), a simple, fast and user-friendly
alternative to `find` (respects `.gitignore`, skips hidden files by default).

## Usage

```sh
fd readme                  # names containing "readme", in any subfolder
fd -e sh                   # by extension
fd -t d config             # only directories (-t f: only files)
fd -H -t f zshrc           # hidden files too (add -I for the ones in .gitignore)
fd readme packages         # search another directory
fd -e png -x chafa {}      # run a command on each result
```

To pick a file by typing, use [fzf](../fzf)'s `ctrl-t`, which lists them with fd.

## Config

- `~/.config/zsh/30-fd.zsh` -> `config/30-fd.zsh`: `fd` alias to `fdfind` on
  Debian/Ubuntu, where the binary is renamed.
