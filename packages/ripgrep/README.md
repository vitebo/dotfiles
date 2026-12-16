# ripgrep

Installs [ripgrep](https://github.com/BurntSushi/ripgrep) (`rg`): searches text in
files, fast, skipping hidden files and what's in `.gitignore`.

## Usage

```sh
rg TODO                    # in every file below the current directory
rg -i todo src             # ignoring case, in a directory
rg -t md herdr             # only Markdown files (rg --type-list shows the types)
rg -g '*.zsh' alias        # only files matching a glob (-g '!*.md' excludes)
rg -F 'a.b(c)'             # literal text, not a regex
rg -w -l main              # whole word, only the files' names
rg -C 3 error              # 3 lines around each match
rg --hidden DOT_ROOT       # hidden files too
rg -u DOT_ROOT             # files in .gitignore too (-uu: and hidden ones)
```
