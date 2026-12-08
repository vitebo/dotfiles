# Herdr

When `HERDR_ENV` is `1`, Claude runs in a herdr pane: do terminal layout and work
the user may want to watch through herdr, so it shows in herdr's sidebar. This
counts as the user asking to use Herdr: load the `herdr` skill for the commands.
Outside herdr (`HERDR_ENV` unset), ignore this file.

- Git worktrees: `herdr worktree create --cwd "$PWD" --branch <name> --no-focus`
  (it opens a workspace linked to the repo's, under `~/.herdr/worktrees`) instead
  of `git worktree add` or Claude Code's own worktree tools. Work there with
  absolute paths; remove with `herdr worktree remove --workspace <id>` only the
  worktrees you created, and only when the user agrees.
- Layout of the panes you create: a tab holds at most 4 panes, as a 2×2 grid,
  and your own pane keeps at least the full-height left column (never split it
  down). Stay in your tab while it has room (`herdr pane layout --current`:
  fewer than 3 panes and yours at full height): the first pane splits yours
  right, the second splits the right column down. Only then open a new tab, and
  fill it as a 2×2 grid (split its root pane right, then each column down)
  before opening another.
- Long-running commands (dev servers, watchers, long test or build runs): a
  pane placed by the layout above (`herdr pane split <pane> --direction
  right|down --cwd "$PWD" --no-focus`, then `herdr pane run`), read with
  `herdr pane read` / `pane wait-output`, instead of a background Bash command.
  Quick commands stay in Bash.
- Other agents working alongside (a reviewer, parallel tasks the user wants to
  follow, work you'd give agent teams' teammates): Claude Code can't open
  teammates in herdr, so start each one as its own Claude in a pane instead.
  - Panes: placed by the layout above (a new tab is `herdr tab create --label
    <name>`); one that edits files goes in a pane split from its worktree's root
    pane (above). Create each with `--cwd <dir> --no-focus --env
    CLAUDE_CODE_DISABLE_AGENT_VIEW=1` (splits don't inherit it): otherwise
    `claude` can open the agents view.
  - Start: `herdr agent start <name> --kind claude --pane <id>`, no prompt after
    `--` (it would wait for the whole first turn and lose the name on timeout).
    `agent_pane_busy` on a new pane: its shell is still loading, retry.
  - Task: `herdr agent prompt <name> "<one line>"` without `--wait` to each
    agent, so they run in parallel (a long task goes in a briefing file the line
    points to), then `herdr agent wait` each one, in a background Bash command
    when long. A `blocked` agent waits for the user: tell them, don't answer.
  - Read with `herdr agent read <name> --source visible`: a session shows its
    `❯` input box and status line, while "describe a task for a new session" is
    the agents view (a pane without the env). Ask for long results as a
    Markdown file, replied with its path.
  - End each agent as soon as you no longer need it (result read, no more
    tasks for it): `herdr pane close <id>` ends its Claude (`claude --resume`
    keeps the conversation) and frees room in the layout; a tab's last pane
    closes the tab. Keep it only while the user works in it (its pane focused)
    or asked to keep it. Stop any background session you started with
    `claude stop <id>` (ids in `claude agents --json`).
  - Subagents stay fine for research whose result only Claude needs.
- Keep the skill's safety rules: `--no-focus`, IDs from the JSON responses, never
  close workspaces, tabs or panes you didn't create.
