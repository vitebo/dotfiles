# aws-cli

Installs the [AWS CLI](https://aws.amazon.com/cli/) v2 (`awscli` formula).

## Usage

| Command | Action |
| --- | --- |
| `aws configure sso` | add a profile (once per account) |
| `asp <profile>` | use a profile in this shell (`tab` completes it); `asp` alone clears it |
| `asp <profile> login` | the same, logging in with SSO |
| `asr <region>` | use a region in this shell; `asr` alone clears it |
| `acp <profile>` | switch to a profile's credentials |
| `aws sts get-caller-identity` | which account and role am I using? |

The active profile shows on the right of the prompt. `asp`, `asr` and `acp` come from
oh-my-zsh's `aws` plugin ([oh-my-zsh](../oh-my-zsh)).

## Config

- mac only: projects needing AWS in a devcontainer install it from their own
  `devcontainer.json`, with the credentials that make sense there.
- Not versioned: `~/.aws/config` and `~/.aws/credentials` (profiles, SSO, keys),
  per machine like gh's `hosts.yml`. Set them up with `aws configure` or
  `aws configure sso`. Kept in `~/.aws` (not `~/.config/aws-cli`), since
  some tools only look there.
- oh-my-zsh's `aws` plugin, when the CLI is installed: completion, the functions
  above, and the profile in the prompt (only when one is set).
