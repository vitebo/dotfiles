# herdr

Installs [herdr](https://herdr.dev/tui/) (brew), a terminal multiplexer made for
coding agents: workspaces, tabs and panes in a background server (closing the
terminal only detaches), a sidebar showing which agent is working, blocked or
done, and agents resumed in their own conversation after a restart.

On the mac it's where project work happens, agents included; [tmux](../tmux)
stays for servers and devcontainers. The two are never nested (see below).

## Usage

`prefix` is `Ctrl+b`: press it, release, then press the key. So `prefix shift+n` is
`Ctrl+b`, release, `shift+n`. `alt` is the left `option`. Everything also works with
the mouse (click, drag borders, right-click menus).

A **workspace** is a project (the sidebar lists them), its **tabs** are screens of
that project, and a tab splits into **panes**, each one a shell or an agent.

```sh
herdr              # open it (starts its server when needed); prefix q leaves, all keeps running
hz dotfiles        # go to a project
claude             # start an agent: the sidebar shows when it needs you
```

### Open a project or a worktree

| You want | Use |
| --- | --- |
| a project you've been to with `cd` | `hz <query>`, eg `hz dotfiles` |
| a git worktree that exists | `hw <path>`, or just `hw` from its root |
| the same, picked from a list | `prefix alt+w`, from a workspace of that repo |
| a new worktree, only as a second checkout | `prefix shift+g` (created in `~/.herdr/worktrees`) |
| to close the workspaces of removed worktrees | `hwprune` |

`hz`, `hw` and `prefix alt+w` go to the workspace if it's already open, instead of
opening it twice.

- `hz` asks [zoxide](../zoxide) for the directory, so part of the name is enough.
  From a terminal outside herdr it also attaches to it; when herdr isn't running, it
  starts it in that directory (herdr restores its saved workspaces: run `hz` again
  from inside if another one has the focus).
- `hw` labels the workspace after the worktree's folder and groups it under the main
  checkout's, which it opens too when needed. It needs herdr running, and from
  outside it doesn't attach: run `herdr` after it.
- `hwprune` looks for workspaces whose worktree folder is gone and closes only those,
  with whatever still runs in their panes.

A worktree from start to end:

```sh
git worktree add ../my-app-login -b login   # or the project's own command, see below
hw ../my-app-login                          # workspace "my-app-login", focused
# ... work, with its own tabs, panes and agents ...
git worktree remove ../my-app-login         # or the project's own command
hwprune                                     # closes its workspace
```

| Error | Why |
| --- | --- |
| `worktree path not found` | `hw` ran in a subfolder: run it from the worktree's root |
| `not a git repository` | the path isn't in a git repo: use `hz` for other folders |
| `no herdr server is running` | start it with `herdr`, then run `hw` again |
| `worktree actions require a workspace inside a Git work tree` | `prefix alt+w` in a workspace that isn't a repo: go to one of the repo's first |

### Worktrees Claude creates

Each git worktree Claude creates in herdr also shows up in the sidebar, under the
workspace it was asked in, without taking the focus: go there to see its files or run
something in it. Claude itself keeps working from its own pane, and closes that
workspace when the worktree is removed, after you agree.

### Worktrees that are full environments

In some projects each worktree is a full environment, with its own stack, created
and removed by a command of the project. Herdr only shows them: use that command in
place of `git worktree add` / `remove` above.

- Never remove one with herdr (`herdr worktree remove`, or its `remove_worktree`
  action): it skips the project's cleanup, and deletes nested repos ignored by git
  without checking for pending changes. A locked worktree (`git worktree lock`)
  makes it fail, so leave it locked.
- To do both steps at once, wrap them in `~/.zshrc.local` (not here, so no project
  is named in this repo):

  ```sh
  wt() { my-project worktree new "$1" && hw ~/my-project/worktrees/"$1"; }
  wtrm() { my-project worktree rm "$1" && hwprune; }
  ```

### Shortcuts

| Keys | Action |
| --- | --- |
| `prefix q` | detach (everything keeps running) |
| `prefix shift+n` / `prefix shift+g` | new workspace / new workspace on a new git worktree |
| `prefix alt+w` | pick an existing git worktree of this repo and open it as a workspace |
| `prefix w` | workspace navigation: `j/k` pick a workspace, `enter` goes there; `h/l` and `ctrl+j/k` panes; `esc` to leave |
| `prefix g` | goto: every agent and terminal; `b/w/i/d` show blocked / working / idle / done, `/` search, `enter` jumps |
| `prefix c` / `prefix 1` … `9` / `prefix n` / `p` | new tab / go to tab / next / previous |
| `prefix v` / `prefix minus` | split side by side / stacked |
| `prefix h/j/k/l` / `prefix shift+h/j/k/l` | move between / swap panes |
| `prefix r` | resize mode |
| `prefix z` / `prefix x` | zoom / close the pane |
| `prefix shift+p` / `prefix shift+t` / `prefix shift+w` | rename pane / tab / workspace |
| `prefix a` / `prefix shift+a` | next / previous agent (the sidebar's agents order) |
| `prefix o` | open the last notification's target |
| `prefix b` | show / hide the sidebar |
| `prefix [` | copy mode: `v` select, `y` copy, `q` quit; also to scroll back |
| `prefix alt+g` | lazygit in a popup |
| `prefix s` / `prefix ?` | settings / all bindings |

## Config

- `~/.config/herdr/config.toml` -> `config/config.toml`: herdr's default config
  (`herdr --default-config`), with these changes marked `dotfiles:`:
  - `onboarding = false`: no first-run flow; its integrations tab would install
    Claude Code's hook herdr's way (see below).
  - `theme.name = "terminal"`: the terminal's ANSI palette, so herdr follows
    Ghostty's Catppuccin Latte / Mocha, switching live with macOS.
  - `ui.toast.delivery = "herdr"`: when an agent in another tab finishes or
    needs you, herdr shows its own toast; desktop notifications already come from
    [Claude Code](../claude-code) itself, through Ghostty.
  - `ui.sound.enabled = false`: no sounds when agents change state; the toasts
    already show it.
  - `ui.status_indicators = "symbols"`: a different glyph per agent state
    (blocked, working, done, idle) instead of colored dots.
  - workspace navigation (`prefix w`): `j/k` move between workspaces instead of
    `↑/↓`; panes above / below move to `ctrl+j/k` (`h/l` and `←/→` stay on panes).
  - `prefix a` / `prefix shift+a`: next / previous agent, in the sidebar's agents
    order (navigate mode has no keys for the agents list; unset by default).
  - `prefix alt+w`: pick an existing git worktree and open it as a workspace
    (unset by default). `remove_worktree` stays unset: a worktree that is a full
    environment is removed by its project's command (see above).
  - `prefix alt+g` (left `option` is `alt` in Ghostty): [lazygit](../lazygit) in
    a popup, on the focused pane's repo (`HERDR_ACTIVE_PANE_CWD`); `q` closes it.
  - `ui.tab_bar_right`: the right end of the tab bar shows the mac the panes run
    on, its local hostname (`scutil --get LocalHostName`), so a window attached
    with `herdr --remote` isn't mistaken for the local herdr. The entry is
    presentation, read from the local config, but its command runs on the Herdr
    server, so it names the remote mac. Each mac's local hostname is set by hand
    to name the device (System Settings > General > Sharing > Local hostname,
    eg `work`): `hostname` (herdr's `hostname` entry) is often just `Mac`.

  The settings panel (`prefix s`) writes its changes into this file, in place
  and keeping the comments: review them with git like any other change.
- Claude Code: `~/.claude/hooks/herdr-agent-state.sh` -> `config/claude-hook.sh`,
  run on `SessionStart` by `~/.claude/settings.json` ([claude-code](../claude-code))
  only when the file exists, and never in a background session (`CLAUDE_JOB_DIR`
  set, see below). It sends the session id to herdr's socket, so after
  a restart herdr reopens each pane's Claude with `claude --resume <id>` (its
  exact conversation). It does nothing outside herdr, and needs `python3` (macOS
  has it with the Command Line Tools). The working / blocked / done states don't
  need it: herdr reads them from the screen.
  - The script is the one `herdr integration install claude` writes (v11),
    unchanged. That command, and the integrations tab of the settings panel, aren't
    used: they write an absolute path into `settings.json`. `herdr integration
    status` reads the script's version, so it shows `claude: current (v11)`.
  - When a herdr upgrade marks the integration outdated, regenerate it in a
    throwaway dir and copy the script (compare the matcher in `$tmp/settings.json`
    with ours):

    ```sh
    tmp="$(mktemp -d)" && CLAUDE_CONFIG_DIR="$tmp" herdr integration install claude \
      && cp "$tmp/hooks/herdr-agent-state.sh" packages/herdr/config/claude-hook.sh
    ```
- Claude Code skill and rule, so Claude does its terminal work through herdr when
  it runs in a herdr pane:
  - `~/.claude/skills/herdr` -> `config/skill`: herdr's official skill, the output
    of `herdr --skill` unchanged (the CLI's commands, IDs, agents, worktrees and
    safety rules). Regenerate it after a herdr upgrade:
    `herdr --skill > packages/herdr/config/skill/SKILL.md`.
  - `~/.claude/rules/herdr.md` -> `config/claude-rule.md`: the official skill only
    triggers when you mention herdr; this rule, always loaded, asks Claude to use
    it whenever `HERDR_ENV=1`: each git worktree it creates also opened in herdr,
    under the workspace it runs in (see above), long-running commands in a
    pane, and other agents, teammates included, as Claude sessions started with
    `herdr agent start`, each closed with its pane once Claude no longer needs
    it. Outside herdr it does nothing.
    The panes Claude creates follow one layout: a tab is at most a 2×2 grid (4
    panes) and Claude's own pane keeps the full-height left column, so up to two
    panes go next to it, stacked in the right column; a new tab opens only when
    that's full, and fills as a 2×2 grid before the next one.
    Their panes are created with `CLAUDE_CODE_DISABLE_AGENT_VIEW=1`: with Claude
    Code's "Open agents view by default" (`/config`), a bare `claude` opens the
    agents view instead of a session. The task isn't passed to `agent start`
    (which would then wait for the whole first turn, and lose the agent's name
    on timeout) but sent with `herdr agent prompt`, so the agents run in parallel.
- `~/.config/zsh/35-herdr.zsh` -> `config/35-herdr.zsh`: `hz` (like tmux's `tz`),
  `hw` and `hwprune`.
- Upgrades go through `brew upgrade herdr`; `herdr update` is only for herdr's
  own installer.
- Not versioned: sessions, logs and layout snapshots (`~/.config/herdr/sessions`,
  `~/.local/state/herdr`). `uninstall.sh` keeps them.

mac only: Claude Code runs on the host, and devcontainers keep tmux.

## herdr and tmux

Don't run one inside the other:

- herdr inside tmux: tmux takes some of herdr's keys and mouse events, and the
  maintainers don't support tmux-specific issues.
- tmux inside a herdr pane: herdr only sees `tmux`, not the agents running in it.
  Fine for a shell on a server (`ctrl+b ctrl+b` sends the prefix to the inner
  tmux), never for agents.
- herdr removes `TMUX` from its panes, so the [tmux](../tmux) Claude hook does
  nothing there.
- Claude Code's agent teams run in-process (`"teammateMode": "in-process"`, see
  [claude-code](../claude-code)): herdr has no agent teams support, so in herdr
  the rule above has Claude start each worker as a herdr agent instead of a
  teammate. Each one shows in the sidebar, asks for permissions in its own pane,
  and is resumed after a restart. What's lost is the team's shared task list and
  mailbox: the lead sends the work with `herdr agent prompt` and reads it back
  with `herdr agent read`.
- `"teammateMode": "tmux"` isn't used: it opens the teammates in a separate tmux
  server, only visible by attaching to it from a herdr pane (tmux inside herdr).
  With no other tmux server running, tmux-continuum would also restore the last
  save into it and save over the saves every 15 minutes, and the teammates would
  inherit the lead's `HERDR_PANE_ID`, so herdr's hook would report them as the
  lead's pane.

Moving a Claude session from tmux to herdr: leave it in tmux (`/exit`), then in a
herdr pane in the same directory run `claude --resume` and pick the conversation
(or `claude --continue` for the latest one there). Never keep the same session
open in both. Once resumed in herdr, the hook reports it, so herdr restores it
after a restart.

Background sessions (Claude Code's agent view, `claude --bg`) opened in a pane run
`claude attach <id>`: herdr detects them, but their hook runs in Claude Code's
daemon with the variables of the pane they were started from (`HERDR_PANE_ID`
included), so it would report them to that pane, not the one showing them:
`settings.json` skips it when `CLAUDE_JOB_DIR` is set, and herdr gets no
session to resume (after a restart, attach them again). For the same reason
the rule finds a background session's pane by its title, not `HERDR_PANE_ID`.
They don't turn on enhanced keys either, so a real `shift+enter` reaches them
as a plain enter: [ghostty](../ghostty) sends ESC + CR
for it instead, a new line in Claude Code (also `option+enter` or `ctrl+j`).

Prerequisites: none; [claude-code](../claude-code) for the hook, skill and rule,
[lazygit](../lazygit) for the popup, [jq](../jq) for `hw`, `hwprune` and `hz`,
[zoxide](../zoxide) for `hz`.
