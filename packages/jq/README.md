# jq

Installs [jq](https://jqlang.org), a command-line JSON processor, on linux.
macOS ships it (`/usr/bin/jq`, since macOS 15), so there's no `_brew.sh`.

## Usage

```sh
curl -s <url> | jq .                                    # format and color
jq '.items[].name' file.json                            # a field of each item
jq -r '.version' package.json                           # without the quotes
jq -r '.items[] | select(.n > 2) | .name' file.json     # only some items
```
