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
- Another agent working alongside (a reviewer, a parallel task the user wants to
  follow): `herdr agent start` in a sibling pane. Subagents stay fine for
  research whose result only Claude needs.
- Keep the skill's safety rules: `--no-focus`, IDs from the JSON responses, never
  close workspaces, tabs or panes you didn't create.
