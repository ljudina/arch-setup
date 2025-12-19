#!/usr/bin/env bash
set -euo pipefail

APP_ID="calcure-popup"
TERM="${TERMINAL:-${WAYBAR_TERMINAL:-}}"

# detect a terminal if none set
detect_terminal() {
  local candidates=(ghostty kitty alacritty foot wezterm konsole gnome-terminal)
  for t in "${candidates[@]}"; do
    command -v "$t" >/dev/null 2>&1 && { echo "$t"; return 0; }
  done
  return 1
}

# how to execute a command in each terminal
term_exec() {
  local term="$1"; shift
  case "$term" in
    ghostty)        exec ghostty --class="$APP_ID" -e "$@" ;;
    kitty)          exec kitty   --class "$APP_ID" "$@" ;;
    alacritty)      exec alacritty --class "$APP_ID" -e "$@" ;;
    foot)           exec foot    --app-id="$APP_ID" "$@" ;;
    wezterm)        exec wezterm start --class "$APP_ID" -- "$@" ;;
    konsole)        exec konsole --appname "$APP_ID" -e "$@" ;;
    gnome-terminal) exec gnome-terminal --title="$APP_ID" -- "$@" ;;
    *) return 1 ;;
  esac
}

# Toggle: if app exists, kill it; otherwise launch it
if pgrep -f "$APP_ID" >/dev/null 2>&1; then
  pkill -f "$APP_ID"
  exit 0
fi

if [[ -z "$TERM" ]]; then
  TERM="$(detect_terminal)" || { echo "No terminal found. Set \$TERMINAL."; exit 1; }
fi

# Launch calcure inside chosen terminal
term_exec "$TERM" calcure
