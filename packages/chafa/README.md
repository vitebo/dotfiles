# chafa

Installs [chafa](https://hpjansson.org/chafa/), which shows images (and animated
GIFs) in the terminal.

It picks the best format the terminal supports: Ghostty's kitty graphics protocol
for full-resolution images, Unicode blocks with colors elsewhere. In a devcontainer
the image renders in the host's Ghostty too.

## Usage

```sh
chafa image.png               # as big as the terminal allows
chafa -s 60x30 image.png      # at most 60 columns by 30 rows
chafa animation.gif           # plays until ctrl+c
```

## Integrations

- [tmux](../tmux): `allow-passthrough on` lets chafa reach Ghostty
  through tmux, so images keep full resolution inside tmux.
