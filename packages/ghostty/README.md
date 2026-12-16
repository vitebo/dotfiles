# ghostty

Installs the [Ghostty](https://ghostty.org) terminal (brew cask).

## Usage

| Keys | Action |
| --- | --- |
| `cmd+t` / `cmd+n` | new window (no native tabs, see below); `alt-enter` from any app ([aerospace](../aerospace)) |
| `cmd+d` / `cmd+shift+d` | split side by side / stacked |
| `cmd+[` / `cmd+]` | previous / next split |
| `cmd+shift+enter` | zoom the split in / out |
| `cmd+w` | close the split or window |
| `cmd+f`, `cmd+g` / `cmd+shift+g` | search the scrollback, next / previous match |
| `cmd+↑` / `cmd+↓` | jump to the previous / next command |
| `cmd+←` / `cmd+→` / `cmd+backspace` | start / end of the line / delete to its start |
| `cmd+k` | clear the screen |
| `cmd+=` / `cmd+-` / `cmd+0` | bigger / smaller / default font |
| `cmd+shift+p` | command palette |
| `cmd+shift+,` | reload the config |
| `shift+enter` | new line instead of running or sending |
| left `option` + key | `alt` shortcuts of terminal apps; the right one types characters |

`ghostty +list-keybinds` lists them all. For splits that survive closing the window,
use [herdr](../herdr) or [tmux](../tmux).

## Config

- `~/.config/ghostty/config.ghostty` -> `config/config.ghostty`: versioned here so
  changes can be tracked. Ghostty defaults, except:
  - Catppuccin theme, Latte in light mode and Mocha in dark mode, switching live
    with the macOS appearance. Terminal tools (on the mac and in devcontainers)
    are configured to follow Ghostty's colors and light / dark mode.
- `~/.config/ghostty/themes/catppuccin-{latte,mocha}.conf` -> `config/themes/`: the
  official [Catppuccin port](https://github.com/catppuccin/ghostty), vendored as is
  (MIT, `config/themes/LICENSE`). Ghostty's built-in "Catppuccin Latte" / "Mocha"
  themes aren't the port: their ANSI colors differ (Latte even swaps black and
  white), and every tool using the terminal's colors sees them.
  - `cmd+t` opens a new window instead of a native tab: native tabs are separate
    windows for AeroSpace, which would tile each one. Use AeroSpace's accordion
    layout (`alt-,`) for tabs, or Ghostty splits (`cmd+d` / `cmd+shift+d`).
  - no titlebar (`macos-titlebar-style = hidden`): AeroSpace places and sizes the
    windows, so the close / minimize / maximize bar only takes space. The frame and
    rounded corners stay; `option`+drag on the frame still moves a window.
  - more padding around the text (12 points left / right, 8 top / bottom, balanced),
    instead of 2.
  - left `option` acts as `alt` (`macos-option-as-alt = left`), so terminal apps
    get alt shortcuts (eg Claude Code's `option+enter`, `option+p`); the Brazilian
    layout defaults to option typing characters, which the right `option` still does.
  - `shift+enter` sends ESC + CR, like `option+enter`, so it's a new line in Claude
    Code everywhere, [herdr](../herdr) included (there, a real `shift+enter` arrives
    as a plain enter in `claude attach` panes). Side effects: in zsh it adds a line
    to the command instead of running it; in Neovim it's `alt+enter`, which
    [nvchad](../nvchad) maps back to enter in insert mode.

mac only: it's a GUI app, and linux is always a devcontainer.

Ghostty embeds JetBrains Mono and Nerd Font symbols, so NvChad icons render
without extra font setup.
