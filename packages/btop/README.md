# btop

Installs [btop](https://github.com/aristocratos/btop), a terminal resource monitor
(CPU, memory, disks, network, processes): `btop`.

## Usage

Run `btop`. Everything is clickable, or:

| Keys | Action |
| --- | --- |
| `↑` / `↓`, `enter` | select a process, show its details |
| `f` or `/` | filter processes (`delete` clears it) |
| `←` / `→`, `r` | sort by another column, reverse the order |
| `e` | processes as a tree |
| `t` / `k` | terminate / kill the selected process |
| `1` … `4` | show / hide CPU, memory, network, processes |
| `+` / `-` | update slower / faster |
| `o` / `h` / `q` | options / all keys / quit |

## Config

- `~/.config/btop/btop.conf` -> `config/btop.conf`: only our changes; btop's defaults
  apply for the rest (`btop --default-config` prints them).
  `save_config_on_exit = false`, so settings changed in btop's menu last only until
  it quits: make them permanent in `config/btop.conf`.
- mac only: it monitors the host; inside a devcontainer it would only see the
  container.

Colors: btop's built-in `TTY` theme, made of the terminal's ANSI colors, so it follows
Ghostty's Catppuccin Latte / Mocha. Not the official
[port](https://github.com/catppuccin/btop): it's one static theme per flavor, and
the ANSI colors switch live (root `CLAUDE.md`, "Themes").
