# git-delta

Installs [delta](https://github.com/dandavison/delta) (`git-delta` package, `delta`
command): a syntax-highlighting pager for `git diff`, `git show`, `git log -p`,
`git add -p`, blame and grep output.

## Usage

Nothing new to type: `git diff`, `git show`, `git log -p` and `git add -p` already go
through it.

| Keys, in the diff | Action |
| --- | --- |
| `n` / `N` | next / previous file |
| `/` | search |
| `q` | quit |

Side by side:

```sh
git -c delta.side-by-side=true diff          # one command
export DELTA_FEATURES=+side-by-side          # this shell session (`+` alone to undo)
```

## Config

- `~/.config/git-delta/git-delta.config` -> `config/git-delta.config`: delta's
  recommended git config (pager, `n` / `N` to jump between files, `zdiff3`
  conflicts). Light / dark mode detected from the terminal (lazygit passes it
  with `--light` / `--dark`) and syntax colors from the terminal's 16 ANSI colors
  (`syntax-theme = ansi`): syntax colors follow Ghostty's Catppuccin flavor; the
  added / removed line backgrounds are delta's own light / dark defaults. Not the
  official [port](https://github.com/catppuccin/delta): it's one static feature
  per flavor, and the ANSI colors switch live (root `CLAUDE.md`, "Themes").
- The git config ([git](../git)) includes that file; git ignores
  the include when it's missing, so git only uses delta where it's installed.

Prerequisites:

- [git](../git)
