#!/usr/bin/env bash
# tmux-cheatsheet plugin
# Bind prefix + ? to show a categorized keybinding cheatsheet in a popup

CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCRIPT="$CURRENT_DIR/scripts/show-cheatsheet.sh"

# Bind prefix + ? to show cheatsheet in a popup
tmux bind-key ? display-popup -w 64 -h 80% -E "bash '$SCRIPT' | less -R"
