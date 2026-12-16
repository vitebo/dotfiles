# bat

Installs [bat](https://github.com/sharkdp/bat), a `cat` clone with syntax
highlighting and git integration.

## Usage

```sh
bat file.ts                   # highlighted, with line numbers and git changes
bat -p file.ts                # plain: only the highlighting, easy to copy
bat -r 10:20 file.ts          # only those lines
bat -d file.ts                # only the lines changed since the last git add
bat -A file.txt               # show tabs, line ends and other invisible characters
curl -s <url> | bat -l json   # from a pipe, saying the language
man git                       # man pages are colored by bat too
```

Long files open in a pager: `/` searches, `n` / `N` next / previous match, `q` quits.

## Config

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
