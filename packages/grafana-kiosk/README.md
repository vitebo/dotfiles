# grafana-kiosk

Installs [Grafana Kiosk](https://github.com/grafana/grafana-kiosk)
(`grafana-kiosk`): opens a Grafana dashboard or playlist in Chrome, full screen
without Grafana's menus, logging in first when needed.

- `~/.config/mise/conf.d/grafana-kiosk.toml` -> `config/mise.toml`: the tool as a
  mise tool (`github:grafana/grafana-kiosk`, the GitHub release binary; it isn't in
  Homebrew).
- Only the binary is installed: the Grafana URL and the login are per machine, so
  they're passed when it runs, as flags or in a config file kept out of the repo:

  ```sh
  grafana-kiosk -URL=https://grafana.example.com/d/<uid> -login-method=goauth -kiosk-mode=tv
  grafana-kiosk -c ~/.config/grafana-kiosk/config.yaml   # flags are ignored then
  ```

  `-login-method` is `anon` (default), `local`, `gcom`, `goauth`, `apikey`,
  `aws`...; `-playlists` when the URL is a playlist; `-window-position` /
  `-window-size` to pick the display. `grafana-kiosk -h` lists everything, and the
  [upstream README](https://github.com/grafana/grafana-kiosk#usage) has the config
  file and its `KIOSK_*` env vars.
- It drives its own Chrome (incognito, temporary profile by default), not your
  logged-in one; quit it with `Ctrl+C` in the terminal that started it.
- mac only: it shows the dashboard on the host's screen.

Prerequisites: [mise](../mise), [google-chrome](../google-chrome).
