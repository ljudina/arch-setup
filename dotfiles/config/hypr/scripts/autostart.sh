#!/usr/bin/env bash
set -euo pipefail

waybar &
hyprpaper &
udiskie --tray --automount --file-manager nautilus &
iwgtk -i &
