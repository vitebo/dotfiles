# slack

Installs [Slack](https://slack.com) (`slack` cask, auto-updates). mac only: it's a
GUI app. Login is per machine (personal / work workspaces), nothing versioned.

## Integrations

- [aerospace](../aerospace): Slack windows always open on workspace 9
  (`on-window-detected`, app id `com.tinyspeck.slackmacgap`).
- [sketchybar](../sketchybar): Slack icon with its unread state, read
  from its Dock badge through the Dock's accessibility tree, with the Accessibility
  permission SketchyBar inherits from AeroSpace (number of mentions / DMs highlighted, `•` for unread channels,
  dimmed when Slack is closed), refreshed every 10s and when switching apps; click
  opens Slack. Notification contents aren't shown: macOS doesn't expose them, and
  Slack's API would need a per-account token.

## Theme (by hand)

Catppuccin's [official Slack port](https://github.com/catppuccin/slack) (MIT) is a
theme string, imported in Slack: profile picture → Preferences → Themes → Import
theme, then paste one of these, unchanged from the port:

- Latte, with Slack in light mode:
  `#EFF1F5,#F8F8FA,#8839EF,#EFF1F5,#DCE0E8,#4C4F69,#8839EF,#E64553,#EFF1F5,#4C4F69`
- Mocha, with Slack in dark mode:
  `#1E1E2E,#F8F8FA,#CBA6F7,#1E1E2E,#11111B,#CDD6F4,#CBA6F7,#EBA0AC,#1E1E2E,#CDD6F4`

Slack keeps one theme: it doesn't swap it when macOS changes mode, so import the
flavor of the mode you use most. Since Slack's redesign, the string's colors are
mapped to Slack's built-in ones (the port's note), close to the palette but not
exact. Slack saves it, nothing versioned.
