#!/usr/bin/env bash
# Wallpaper: the Apple logo on a Catppuccin gradient.
set -euo pipefail

DOT_PACKAGE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOT_ROOT="$(cd "${DOT_PACKAGE_DIR}/../.." && pwd)"
source "${DOT_ROOT}/core/lib.sh"

_dot_title "wallpaper"

# Linked where System Settings' file picker finds it; setting it as the wallpaper
# is done by hand (see README).
_dot_link "${DOT_PACKAGE_DIR}/config/apple-magenta-pink-1920x1080.png" \
    "${HOME}/Pictures/Wallpapers/apple-magenta-pink-1920x1080.png"

_dot_ok "wallpaper linked (set it by hand, see packages/wallpaper/README.md)"
