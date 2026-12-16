# oh-my-zsh

[oh-my-zsh](https://github.com/ohmyzsh/ohmyzsh): zsh framework providing the
prompt (theme), plugins, completion (`compinit`), history options, key bindings
and common aliases.

## Usage

Moving around:

| Type | Action |
| --- | --- |
| `..`, `...`, `....` | up one, two, three directories |
| `-` / `d`, then `1` … `9` | previous directory / list the latest ones, go to one |
| a directory's name | `cd` into it |
| `md <path>` | create a directory and its parents |
| the start of a command, then `↑` | earlier commands that start like it |
| `ctrl+x ctrl+e` | edit the command line in nvim |

[fzf](../fzf) (`ctrl-r`, `ctrl-t`, `alt-c`) and [zoxide](../zoxide) (`z`) do the rest.

Git (the `git` plugin):

| Alias | Command |
| --- | --- |
| `gst` / `gd` / `gds` | status / diff / diff of what's staged |
| `gaa` / `ga <file>` | add everything / a file |
| `gcmsg "<message>"` | commit with a message |
| `gcn!` | amend the last commit, keeping its message |
| `gsw <branch>` / `gswc <branch>` / `gcm` | switch branch / create one / go to main |
| `gl` / `gp` / `gpsup` | pull / push / first push of a new branch |
| `gpf` | force push, refused if someone else pushed |
| `glog` | history as a graph |
| `gsta` / `gstp` | stash / bring it back |
| `grbm` / `grbc` / `grba` | rebase onto main / continue / abort |
| `grs <file>` | discard a file's changes (no undo) |
| `gwta` / `gwtls` / `gwtrm` | worktree add / list / remove |

`alias | grep git` lists them all. The other plugins' aliases are in each tool's README:
[docker](../docker), [kubectl](../kubectl), [helm](../helm), [aws-cli](../aws-cli),
[tmux](../tmux).

## Config

- The framework is cloned to `~/.local/share/oh-my-zsh` (not with the official
  installer, which would replace `~/.zshrc`). It updates itself.
- `~/.config/zsh/22-oh-my-zsh.zsh` -> `config/22-oh-my-zsh.zsh`: the versioned config
  (theme, plugins), loaded by `~/.zshrc` like any package snippet. Defaults for now
  (`robbyrussell` theme, `git` plugin), plus the `fzf` / `zoxide` / `tmux` / `docker`
  / `aws` / `mise` / `kubectl` / `helm` plugins when their tool is installed
  ([fzf](../fzf), [zoxide](../zoxide),
  [tmux](../tmux), [docker](../docker),
  [aws-cli](../aws-cli), [mise](../mise),
  [kubectl](../kubectl), [helm](../helm)).

Personal aliases or options go in a package's own zsh snippet (`<NN>-<name>.zsh`,
loaded in `NN` order, after oh-my-zsh when its `NN` is above 22), not in `$ZSH_CUSTOM`.
Snippets that extend `fpath` need an `NN` below 22, since oh-my-zsh runs `compinit`.

Prerequisites:

- [zsh](../zsh)
- [git](../git)
