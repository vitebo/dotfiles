# tmux

Installs [tmux](https://github.com/tmux/tmux), a terminal multiplexer: sessions
that survive closing the terminal, with windows (tabs) and panes (splits).

## Usage

`prefix` is `Ctrl+b`: press it, release, then press the key.

A **session** is a project that keeps running after you leave it, its **windows** are
tabs, and a window splits into **panes**.

```sh
tz dotfiles        # session in the directory zoxide finds, or back to it
# ... prefix d leaves it running ...
tl                 # what's running
ta dotfiles        # come back
```

| Command | Action |
| --- | --- |
| `tz <query>` | open, or go back to, a session in the directory [zoxide](../zoxide) finds, named after it; works inside tmux too |
| `tds` | open, or go back to, a session for the current directory (from outside tmux) |
| `ts <name>` / `ta <name>` | new session / attach to one |
| `tl` | list sessions |
| `tkss <name>` / `tksv` | kill a session / kill all of them |

All but `tz` come from oh-my-zsh's `tmux` plugin ([oh-my-zsh](../oh-my-zsh)).

| Keys | Action |
| --- | --- |
| `prefix d` | detach (the session keeps running; `ta` / `tmux attach` to come back) |
| `prefix s` | list sessions to switch to |
| `prefix $` | rename the session |
| `prefix c` | new window |
| `prefix 1` … `9` | go to window |
| `prefix n` / `p` / `Tab` | next / previous / last window |
| `prefix ,` | rename the window |
| `prefix %` / `"` | split left-right / top-bottom |
| `prefix h/j/k/l` | move between panes (or click) |
| `prefix q` + number | jump to the pane with that number (shown for 3s) |
| `prefix H/J/K/L` | resize the pane by 5 cells, repeat the key to keep going (or drag the border) |
| `prefix T` | name the pane, shown in its label (empty: back to the command) |
| `prefix !` / `prefix B` | move the pane to its own window / bring a window's pane back next to this one (asks for the window number) |
| `prefix z` | zoom the pane in / out |
| `prefix x` | close the pane (or `exit`) |
| `prefix X` | kill the session (asks first); you land in another session |
| `prefix [` | copy mode: `v` select, `y` copy, `q` quit; also to scroll back |
| `prefix r` | reload the config |
| `prefix Ctrl-s` / `prefix Ctrl-r` | save / restore sessions (tmux-resurrect) |
| `prefix a` | menu of Claude Code agents |
| `prefix ?` | list all bindings |

## Config

- `~/.config/tmux/tmux.conf` -> `config/tmux.conf`: tmux defaults (prefix
  `Ctrl+b`) plus a few essentials marked `dotfiles:` (mouse, numbering from 1,
  splits in the current directory, `prefix h/j/k/l` for panes, `prefix H/J/K/L`
  to resize them, vim copy mode, clipboard through the terminal, `prefix r` to
  reload, 10ms escape time).
- Theme: [Catppuccin's official tmux theme](https://github.com/catppuccin/tmux)
  (a plugin, below), Latte or Mocha following the light / dark mode the terminal
  reports (Ghostty follows macOS), switched live (tmux 3.6+): tmux's `client-light-theme` /
  `client-dark-theme` hooks load it again with the other flavor. A terminal that
  doesn't report its background gets Mocha.
  - `~/.config/tmux/catppuccin.conf` -> `config/catppuccin.conf`: loads the theme
    with our changes to its options: rounded windows, icons for window flags, the
    window name instead of the pane title, the pane labels below. It's loaded in
    the two steps its `catppuccin.tmux` runs, with our options in between, after a
    reset: the theme keeps the colors it loaded first, and the reset also clears
    some of our options.
  - tmux's other screens (menus, `prefix s`, `prefix q`'s numbers, copy mode) use
    tmux's theme colours (`light-theme-*` / `dark-theme-*`), set to the official
    palette in `status-line.conf` and switched by tmux itself; copy mode's search
    matches use the grey ones, readable in both.
- `~/.config/tmux/status-line.conf` -> `config/status-line.conf`: status line at the
  top, with the theme's modules: the current session (`prefix s` lists them all)
  and windows on the left; on the right, the current kubectl context (the theme's
  kube module with the cluster name only, refreshed every 15s, hidden without
  kubectl or a context; see [kubectl](../kubectl)).
- Pane borders, in the theme's colors (no half-coloured indicator), with the
  theme's label above each pane: its number and name. The name is set with
  `prefix T` (a pane option, `@dot_pane_name`; not restored by tmux-resurrect),
  else it's the running command, Claude Code shown as `claude` rather than its
  version. `prefix T` replaces the default pane title prompt: apps overwrite the
  title (Claude Code keeps its session title there). Labels only show in windows
  with splits: `~/.config/tmux/pane-labels.sh` -> `config/pane-labels.sh`, run by
  tmux's hooks when panes come and go, turns `pane-border-status` on and off per
  window.
- Apps inside tmux follow the terminal's light / dark mode too: tmux answers their
  DSR 996 queries and forwards mode 2031 change reports (after re-reading the
  terminal's background, which Ghostty answers).
- `allow-passthrough on`: apps can send sequences straight to the terminal, so
  [chafa](../chafa) shows real images (kitty graphics) inside tmux,
  and Claude Code's desktop notifications reach Ghostty.
- Claude Code agents that need you: `~/.claude/hooks/tmux-agent-state.sh` ->
  `config/claude-hook.sh`, run by Claude Code's hooks
  ([claude-code](../claude-code)), records each pane's Claude state
  in tmux options (`@claude_pane`, and the most urgent one in `@claude_window` /
  `@claude_session`). It does nothing outside tmux.
  - States, most urgent first (a window or session shows its most urgent pane):

    | Icon | State | Meaning | Set by |
    | :-: | - | - | - |
    | 󰂞 bell | `attention` | Claude is blocked on you: a permission prompt or an MCP question. Looking at it doesn't clear it, answering does | `PermissionRequest`, `Notification` (permission / MCP prompts) |
    | 󰄬 check | `done` | Claude finished its turn and waits for your next message; you haven't looked at it yet | `Stop`, `StopFailure` |
    | 󰔟 hourglass | `working` | Claude is working: you sent a prompt, or a tool just ran (eg right after you approved it) | `UserPromptSubmit`, `PostToolUse` |
    | 󰄭 double check | `read` | A `done` turn you've already seen: you focused its pane, or it finished while you were watching it | tmux's `pane-focus-in` hook, `Stop` |
    | 󰧟 dot | none | Claude runs there but hasn't run a hook yet (started before the hooks, or idle since); `prefix + a` only | `prefix + a` finds its `claude` process |

    The state is cleared when the session ends (`SessionEnd`).
  - Status line: the state icon before each window's name; other windows in
    `attention` get their number on red, and other sessions in `attention` are
    listed on the right, on red.
  - `prefix + a`: a menu (`~/.config/tmux/claude-agents.sh` ->
    `config/claude-agents.sh`) with every pane running Claude Code, found by its
    `claude` process: state icon (a dot until it runs a hook), session and window,
    and Claude's session title. The ones that need you come first, then done, working
    and read; Enter or the item's number jumps there.
- `focus-events on`: apps learn when the terminal gains / loses focus (Claude Code
  uses it to notify you when you're away). With extended keys and passthrough, this
  is the tmux setup [Claude Code's terminal docs](https://code.claude.com/docs/en/terminal-config.md)
  recommend.
- `~/.config/zsh/34-tmux.zsh` -> `config/34-tmux.zsh`: `tz <query>` opens (or goes
  back to) a session in the directory [zoxide](../zoxide) finds,
  named after it.
- Plugins, through [TPM](https://github.com/tmux-plugins/tpm): `install.sh` clones
  each `@plugin` of `tmux.conf` into `~/.local/share/tmux/plugins` (outside the repo,
  like oh-my-zsh); `prefix + I` / `prefix + U` install / update them by hand.
  - [catppuccin/tmux](https://github.com/catppuccin/tmux) (MIT): the theme, at a
    release tag (`#v2.3.2` in `tmux.conf`, cloned at that tag). `prefix + U`
    doesn't move a tag: to update, change it, delete
    `~/.local/share/tmux/plugins/tmux` and run `install.sh`.
  - [tmux-resurrect](https://github.com/tmux-plugins/tmux-resurrect): saves and
    restores sessions, windows, panes (layout, current directory) and some programs:
    nvim (with its arguments, eg `nvim .`, without its open buffers), lazygit, and
    Claude Code, reopened as `claude --continue` (its latest conversation in that
    directory). Saves go in `~/.local/share/tmux/resurrect`, not versioned. Pane
    contents (the text on screen) aren't saved.
  - [tmux-continuum](https://github.com/tmux-plugins/tmux-continuum): saves every 15
    minutes, and restores the last save when the tmux server starts, eg the first
    `tmux` after a reboot. The Claude states (bell, check...) aren't restored: they
    come back on each agent's next hook.

Prerequisites: [git](../git) (plugins); [zoxide](../zoxide) for `tz`.
