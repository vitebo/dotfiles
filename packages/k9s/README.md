# k9s

Installs [k9s](https://k9scli.io), a terminal UI for Kubernetes clusters.

## Usage

Run `k9s`: it opens on kubectl's current context (`k9s --context <name>` for another).
Type `:` and a resource to list it, then act on the selected line.

| Keys | Action |
| --- | --- |
| `:pod`, `:deploy`, `:svc`... | list a resource; `:pod <namespace>` in a namespace |
| `:ctx` / `:ns` | switch context / namespace |
| `/` + text | filter the list (`esc` clears it) |
| `enter` / `esc` | go into the selected item / back |
| `l` / `p` | logs / the previous container's logs (after a crash) |
| `d` / `y` | describe / YAML |
| `s` | shell in the pod |
| `shift+f` | port forward |
| `e` | edit |
| `ctrl+d` / `ctrl+k` | delete (asks first) / kill (**doesn't ask**) |
| `?` / `ctrl+a` | keys of this screen / every resource name |
| `:q` | quit |

On clusters you shouldn't touch, `k9s --readonly` turns off everything that changes
them.

## Config

- `~/.config/k9s/config.yaml` -> `config/config.yaml`: only our changes (none yet);
  k9s defaults apply for the rest. Linked on its own: `~/.config/k9s` also holds
  k9s state and per-cluster settings (`clusters/`, `aliases.yaml`, `skins/`...).
- `~/.config/k9s/skins/catppuccin-{latte,mocha}.yaml` -> `config/skins/`: the
  official [Catppuccin skins](https://github.com/catppuccin/k9s), vendored as is
  (MIT, `config/skins/LICENSE`).
- `~/.config/zsh/43-k9s.zsh` -> `config/43-k9s.zsh`: a `k9s` function asks the
  terminal for its light / dark mode (DSR 996, answered by Ghostty and tmux) and
  starts k9s with the matching skin (`K9S_SKIN`; Mocha when the terminal doesn't
  answer). k9s turns skin colors into fixed RGB, so unlike the other tools it
  can't follow the terminal's palette live: a running k9s keeps its skin until
  restarted. Set `K9S_SKIN` yourself to force one.
- Clusters come from the kubeconfig (`~/.kube/config`), per machine, not versioned.
- mac only: like the AWS CLI, inside devcontainers projects bring their own tools.
