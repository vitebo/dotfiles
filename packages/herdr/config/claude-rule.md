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
- Long-running commands (dev servers, watchers, long test or build runs): a
  sibling pane (`herdr pane split --current --cwd "$PWD" --no-focus`, then
  `herdr pane run`), read with `herdr pane read` / `pane wait-output`, instead of
  a background Bash command. Quick commands stay in Bash.
- Other agents working alongside (a reviewer, parallel tasks the user wants to
  follow, work you'd give agent teams' teammates): Claude Code can't open
  teammates in herdr, so start each one as its own Claude with
  `herdr agent start <name> --kind claude --pane <id>` instead. One agent goes in
  a sibling pane; several get a tab of their own
  (`herdr tab create --cwd "$PWD" --label <name> --no-focus`: the first one in
  its root pane, the others in `herdr pane split` panes). Agents that edit files
  each get their own worktree (above) and start in its workspace.
  - Send all the tasks with `herdr agent prompt` without `--wait`, so they run
    in parallel, then `herdr agent wait` each one (a background Bash command for
    long tasks). A `blocked` agent waits for the user: tell them, don't answer
    for it.
  - Read a short reply with `herdr agent read <name> --source visible` (Claude
    Code's screen doesn't reach the scrollback `recent` reads); ask for a longer
    result as a Markdown file, replied with its path.
  - Close the tab when the work is done and the user agrees.
  - Subagents stay fine for research whose result only Claude needs.
- Keep the skill's safety rules: `--no-focus`, IDs from the JSON responses, never
  close workspaces, tabs or panes you didn't create.
