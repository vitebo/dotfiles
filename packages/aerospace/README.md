# aerospace

[AeroSpace](https://github.com/nikitabobko/AeroSpace): i3-like tiling window
manager for macOS (brew cask from the author's tap).

## Usage

`alt` is `Option ⌥`. New windows tile by themselves; the keys move the focus, the
windows and the workspaces.

| Keys | Action |
| --- | --- |
| `alt-h/j/k/l` | focus left / down / up / right |
| `alt-shift-h/j/k/l` | move window |
| `alt-1` … `alt-9` | go to workspace |
| `alt-shift-1` … `alt-shift-9` | move window to workspace |
| `alt-tab` | previous workspace |
| `alt-shift-tab` | move the workspace to the next monitor |
| `alt-/` / `alt-,` | tiles / accordion layout (toggles orientation) |
| `alt--` / `alt-=` | resize |
| `alt-shift-f` | full screen, on and off |
| `alt-enter` | new Ghostty window (asks once to let AeroSpace control Ghostty) |
| `alt-shift-;` | service mode, below |

Service mode takes one key and goes back to normal:

| Key | Action |
| --- | --- |
| `esc` | apply config changes: render + reload AeroSpace, reload SketchyBar + JankyBorders |
| `r` | reset the workspace's layout |
| `f` | float / tile the window |
| `backspace` | close every window of the workspace but the focused one |
| `alt-shift-h/j/k/l` | join the window with the one on that side, in one split |

- Windows as tabs: `alt-,` stacks them, `alt-h/l` goes through them, `alt-/` tiles
  them again. (`alt-,` twice stacks them vertically: then it's `alt-j/k`.)
- Layout got messy: `alt-shift-;`, then `r`.

## Config

- `~/.config/aerospace/aerospace.toml`, rendered from `config/aerospace.toml`: AeroSpace's
  default config, with a few changes marked `dotfiles:` (starts at login, reloads
  on save, numbered workspaces only so `alt-<letter>` keeps typing characters
  like `ç`), 14px gaps around windows (27px on the sides, lined up with
  SketchyBar's items; the top one per monitor, since the MacBook's notched display
  reserves 32pt at the top), and the SketchyBar / JankyBorders
  integration (starts them, notifies SketchyBar of workspace and mode changes and
  of windows moved to another workspace, extra top gap for the bar), and apps
  pinned to workspaces (Slack on 9).

  It's generated, not a symlink: built-in displays all have the same name, but only
  the MacBook's has a notch, so the top gap of built-in displays is
  `@DOT_AEROSPACE_GAP_TOP_BUILTIN@`, 22 by default and 54 on devices without a notch
  (`set` in `profiles/studio`). AeroSpace can't include another file. `render.sh`
  generates it with the values of the profile `install.sh` saved; after editing
  `config/aerospace.toml`, apply it with `alt-shift-;` then `esc`, which renders it
  again and reloads AeroSpace.

First launch: open AeroSpace and grant it the Accessibility permission
(System Settings → Privacy & Security → Accessibility).

mac only: it's a GUI app, and linux is always a devcontainer.
