# gh

Installs [gh](https://cli.github.com), GitHub's command line tool (mac: brew;
linux: GitHub's official apt repository, since distros ship old versions).

## Usage

```sh
gh repo clone <owner>/<repo>
gh pr create             # open a pull request from this branch (asks title and body)
gh co 123                # check out pull request 123
gh pr view --web         # this branch's pull request, in the browser
gh pr diff               # its changes, through delta
gh pr checks             # its CI
gh run watch             # follow a workflow run until it ends
```

`gh <command> --help` shows the rest.

## Config

- `~/.config/gh/config.yml` -> `config/config.yml`: gh's default config, as gh
  writes it (`git_protocol: https`, `co` alias for `pr checkout`). gh rewrites this
  file itself (`gh config set`, `gh alias set`), dropping any comment of ours:
  review those diffs, commit if shared.
- Login: `gh auth login` on each machine, with that machine's account. It's stored
  in `~/.config/gh/hosts.yml` and the keychain, not versioned (hence config files
  are linked one by one).

## Integrations

- [git](../git): git uses gh's login for https on github.com
  (`~/.config/gh/git-credential.config`, included by the git config; what
  `gh auth setup-git` would write). No token prompt on `git push`.
- [git-delta](../git-delta): `GH_PAGER=delta` (`config/35-gh.zsh`), so
  `gh pr diff` looks like `git diff`.

Prerequisites:

- [curl](../curl) (linux)
- [git](../git)
