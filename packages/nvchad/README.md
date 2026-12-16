# nvchad

[NvChad](https://nvchad.com) configuration for Neovim.

## Usage

`space` is the leader key: `space f f` is `space`, `f`, `f`. Press `space` and wait to
see what can follow it.

| Keys | Action |
| --- | --- |
| `space f f` / `space f a` | find a file / including hidden and ignored ones |
| `space f w` | search text in the project |
| `space f o` / `space f b` | recent files / open buffers |
| `ctrl+n` / `space e` | show or hide the file tree / go to it (`g?` shows its keys) |
| `tab` / `shift+tab` / `space x` | next / previous / close buffer |
| `ctrl+h/j/k/l` | move between windows |
| `ctrl+s` | save |
| `;` | command line, like `:` |
| `jk` (insert mode) | back to normal mode |
| `space /` | comment / uncomment the line or selection |
| `space f m` | format the file |
| `gd` / `grr` | go to definition / references |
| `K` / `gra` | documentation / code actions |
| `space r a` | rename the symbol |
| `[d` / `]d` | previous / next diagnostic |
| `alt+i` / `alt+v` | terminal: floating / beside (same key hides it) |
| `space h` / `space v` | new terminal: below / beside (`ctrl+x` leaves its typing mode) |
| `space c h` | NvChad's cheatsheet, with every mapping |

NvChad's `alt+h` (terminal below) doesn't reach nvim on the mac:
[aerospace](../aerospace) takes it.

In the completion menu: `tab` / `shift+tab` move, `enter` accepts, `ctrl+e` closes.

Language servers: `:MasonInstallAll` after the first install. Plugins: `:Lazy sync`,
then commit the new `lazy-lock.json`.

## Config

- `~/.config/nvim` -> `config/nvim`: the [NvChad starter](https://github.com/NvChad/starter),
  versioned here so changes can be tracked. `lazy-lock.json` pins the plugin versions.
- Installs the pinned plugins headlessly, so the first launch is ready to use.
- Theme: Catppuccin Latte when the terminal is light, Mocha (NvChad's `catppuccin`)
  when dark, switching live (`lua/theme.lua`). Nvim reads the terminal's background
  at startup; the config also turns on the terminal's light / dark change reports
  (mode 2031), so a running nvim follows Ghostty, and macOS, on the host and in
  devcontainers. Each flavor has its own base46 cache
  (`~/.local/share/nvim/base46/<theme>/`), compiled the first time it's used.
  NvChad's theme picker can't change it: `chadrc.lua` picks the theme from the mode.
- `alt+enter` in insert mode is a plain enter (`lua/mappings.lua`):
  [ghostty](../ghostty) sends `shift+enter` as `alt+enter`, which would leave
  insert mode.

Prerequisites (installed by their own packages, which run first):

- [git](../git)
- [build-tools](../build-tools)
- [unzip](../unzip)
- [ripgrep](../ripgrep)
- [tree-sitter](../tree-sitter)
- [neovim](../neovim)
- [nerd-font](../nerd-font) (mac; in a devcontainer, the host terminal's font)
