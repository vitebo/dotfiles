# kubectl

Installs [kubectl](https://kubernetes.io/docs/reference/kubectl/)
(`kubernetes-cli` formula), the Kubernetes command line tool.

## Usage

| Alias | Command |
| --- | --- |
| `k` | `kubectl` |
| `kccc` / `kcgc` / `kcuc <context>` | current context / list them / switch |
| `kcn <namespace>` | default namespace of the current context |
| `kgp` / `kgpa` | pods in the namespace / in all of them |
| `kdp <pod>` | describe a pod |
| `kl <pod>` / `klf <pod>` | logs / follow them |
| `keti <pod> -- sh` | shell in a pod |
| `kpf <pod> 8080:80` | local port 8080 to the pod's 80 |
| `kaf <file>` | apply a manifest |
| `krrd <deployment>` | restart a deployment |

From oh-my-zsh's `kubectl` plugin ([oh-my-zsh](../oh-my-zsh)), which has the same
pattern for other resources (`kgd`, `kdd`: deployments; `kgs`, `kds`: services...);
`alias | grep kubectl` lists them all. They act on the current context: check it first
(`kccc`, or tmux's status line). To browse instead of typing, use [k9s](../k9s).

## Config

- Its own package, independent of the `kubectl` Docker Desktop ships in
  `/usr/local/bin` (`/opt/homebrew/bin` comes first in PATH, so this one is used).
- Clusters and credentials live in the kubeconfig (`~/.kube/config`), per machine,
  not versioned.
- oh-my-zsh's `kubectl` plugin, when kubectl is installed: completion and the
  aliases above.
- tmux's status line ([tmux](../tmux)) shows the current context on
  the right (`kubectl config current-context`, cut to the cluster name for EKS
  ARNs), when kubectl is installed.
- mac only: inside devcontainers, projects bring their own tools.

## Local cluster

The local Kubernetes cluster is Docker Desktop's ([docker](../docker)),
nothing else to install: Docker Desktop → Settings → Kubernetes → Enable Kubernetes.
It adds a `docker-desktop` context to the kubeconfig:

```sh
kubectl config use-context docker-desktop   # or: kcuc docker-desktop
kubectl get nodes
```
