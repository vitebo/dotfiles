# lazydocker

Installs [lazydocker](https://github.com/jesseduffield/lazydocker), a terminal UI
for docker and docker compose.

## Usage

Run `lzd`, from a docker compose project's folder to see its services too.

| Keys | Action |
| --- | --- |
| `1` … `6` | project, services, containers, images, volumes, networks |
| `[` / `]` | tabs of the right panel: logs, stats, config... |
| `enter` / `esc` | scroll the right panel / go back |
| `r` / `s` | restart / stop |
| `S` / `u` | start / up (services) |
| `U` / `D` | up / down the whole project |
| `E` | shell in the container |
| `d` | remove |
| `b` | bulk commands, eg prune |
| `/` | filter the list |
| `x` / `q` | all keys / quit |

## Config

- `~/.config/lazydocker/config.yml` -> `config/config.yml`: only our changes (none
  yet); lazydocker's defaults apply for the rest (`lazydocker --config` prints them).
- `~/.config/zsh/42-lazydocker.zsh` -> `config/42-lazydocker.zsh`: `lzd` alias.
- mac only, like docker.
- Colors: lazydocker's default theme, made of the terminal's ANSI colors, so it
  follows Ghostty's Catppuccin Latte / Mocha.

Prerequisites:

- [docker](../docker)
