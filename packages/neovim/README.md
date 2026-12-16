# neovim

Installs [Neovim](https://neovim.io) (`nvim`) and makes it the default editor.

## Usage

`nvim <file>`, or `nvim .` for a folder. It also opens whenever a tool needs an editor
(`git commit`, lazygit's `e`, `ctrl+x ctrl+e` to edit the current command line). Its
shortcuts are in [nvchad](../nvchad).

## Config

- mac: brew.
- linux: latest GitHub release in `/opt/nvim` (apt's version is too old).
- `~/.config/zsh/17-neovim.zsh` -> `config/17-neovim.zsh`: sets `EDITOR` / `VISUAL`.

The editor configuration lives in its own package (eg [nvchad](../nvchad)).

Prerequisites: [curl](../curl) (linux).
