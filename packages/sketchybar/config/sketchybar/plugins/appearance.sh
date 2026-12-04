#!/usr/bin/env bash

# dotfiles: when macOS switches between light and dark mode, reload the bar (its
# colors come from colors.sh) and recolor JankyBorders (packages/jankyborders, whose
# bordersrc reads the appearance too) when it's running.
# Only on the event: `sketchybar --update` also runs this script, and reloading
# from there would loop.

[ "$SENDER" = "appearance_changed" ] || exit 0

# Only when the bar still has the other appearance's color: macOS can post the
# notification more than once for one switch, and a reload started while another
# one runs sketchybarrc leaves the items added in between without its defaults (eg
# the Apple logo in SketchyBar's default font, which isn't installed). The first
# reload sets the new color at the top of sketchybarrc, so the next ones skip it.
source "$CONFIG_DIR/colors.sh"
if ! sketchybar --query bar | grep -q "\"color\": \"${BAR_COLOR}\""; then
    sketchybar --reload
fi
if pgrep -xq borders && [ -x "$HOME/.config/borders/bordersrc" ]; then
    "$HOME/.config/borders/bordersrc"
fi
