# tree

Installs [tree](https://oldmanprogrammer.net/source.php?dir=projects/tree): list
directory contents in a tree-like format.

## Usage

```sh
tree -L 2                     # two levels deep
tree -a -I '.git'             # hidden files too, without .git
tree -d                       # only directories
tree -I 'node_modules|dist'   # without some folders
```

The listing aliases (`l`, `la`, `ll`, `lla`) belong to [eza](../eza).
