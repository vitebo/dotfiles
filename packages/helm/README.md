# helm

Installs [Helm](https://helm.sh), the Kubernetes package manager.

## Usage

| Alias | Command |
| --- | --- |
| `h` | `helm` |
| `hse repo <word>` | search charts in the added repositories |
| `hin <release> <chart>` | install |
| `hup <release> <chart>` | upgrade |
| `hun <release>` | uninstall |

`h list -A` shows what's installed in every namespace. They act on kubectl's current
context: check it first with `kccc` ([kubectl](../kubectl)).

## Config

- Repositories and caches are per machine (`helm repo add` ...), not versioned.
- oh-my-zsh's `helm` plugin ([oh-my-zsh](../oh-my-zsh)): completion and the aliases
  above, when helm is installed.
- mac only, like kubectl.

Prerequisites:

- [kubectl](../kubectl)
