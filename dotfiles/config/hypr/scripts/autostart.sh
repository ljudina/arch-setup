#!/usr/bin/env bash
set -euo pipefail

/usr/lib/polkit-kde-authentication-agent-1 &
waybar &
hyprpaper &
udiskie --tray --automount --file-manager nautilus &

# Give waybar time to create the tray
sleep 2
pkill nm-applet || true
nm-applet --indicator &
