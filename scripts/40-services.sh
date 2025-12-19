#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT_DIR/scripts/lib.sh"

# Bluetooth
enable_service_now bluetooth.service

# Docker
enable_service_now docker.service

# Network service
sudo systemctl enable --now NetworkManager.service
