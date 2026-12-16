# Herdr

When `HERDR_ENV` is `1`, Claude runs in a herdr pane: do terminal layout and work
the user may want to watch through herdr, so it shows in herdr's sidebar. This
counts as the user asking to use Herdr: load the `herdr` skill for the commands.
Outside herdr (`HERDR_ENV` unset), ignore this file.

- Your pane is `HERDR_PANE_ID` (`--current`), except in a background session
  (`CLAUDE_JOB_DIR` set), which inherits the variables of the pane it was
  started from. There, your pane is the one whose `terminal_title_stripped`
  (`herdr pane list`) is your session's `name` (`claude agents --json`, by
  `sessionId` = `$CLAUDE_CODE_SESSION_ID`). Not exactly one: ask the user where
  to open panes, never fall back to a subagent or a new workspace.
- Git worktrees: create them where the project's rules say, else with your worktree
  tool or `git worktree add`. Always, right after creating one, open it in herdr
  too, inside the workspace you run in (it shows under it in the sidebar):
  `herdr worktree open --workspace <yours> --path <worktree> --label <name>
  --no-focus`.
  - Yours is `HERDR_WORKSPACE_ID`; in a background session, the `workspace_id` of
    your pane, found as above. If it isn't in that repo (`worktree_not_found`,
    `not_git_worktree`), use `--cwd <the repo's main checkout>` instead of
    `--workspace`.
  - That workspace is for the user to follow the worktree: who works in it (you or
    an agent) stays in your tab, with absolute paths. Exception: the project's own
    command created it as a full environment (own stack). Then start its agents in
    its workspace, with `--cwd` at the worktree's root (it has the project's
    config), in panes placed by the same layout as below.
  - Remove only the worktrees you created, and only when the user agrees: the way
    they were created (the project's command, your tool or `git worktree remove`),
    then `herdr workspace close` its workspace. Never `herdr worktree remove`, and
    never unlock a full environment's worktree: herdr deletes nested repos ignored
    by git without checking for pending changes.
- Layout of the panes you create: a tab holds at most 4 panes, as a 2×2 grid,
  and your own pane keeps at least the full-height left column (never split it
  down). Stay in your tab while it has room (`herdr pane layout --pane <yours>`:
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
    <name>`), also for one that edits files in its own worktree. Create each
    with `--no-focus --env CLAUDE_CODE_DISABLE_AGENT_VIEW=1` (splits don't
    inherit it; otherwise `claude` can open the agents view) and `--cwd` where
    the agent loads the project's config (usually your cwd, not the worktree:
    give it the worktree's absolute path in its task; a full-environment
    worktree is the exception above).
  - Start: `herdr agent start <name> --kind claude --pane <id>`, no prompt after
    `--` (it would wait for the whole first turn and lose the name on timeout;
    flags like `--agent <name>` are fine). `agent_pane_busy` on a new pane: its
    shell is still loading, retry.
  - Task: `herdr agent prompt <name> "<one line>"` without `--wait` to each
    agent, so they run in parallel (a long task goes in a briefing file the line
    points to), then `herdr agent wait` each one, in a background Bash command
    when long; a wait across a `pane move` ends with `agent_not_running`: wait
    again by name. A `blocked` agent waits for the user: tell them, don't answer.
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
