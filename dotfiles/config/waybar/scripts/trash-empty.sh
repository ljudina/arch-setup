#!/bin/bash
TRASH_DIR="$HOME/.local/share/Trash"

# shred files first
find "$TRASH_DIR/files" -type f -exec shred -fzu -n6 {} \;

# remove empty directories
find "$TRASH_DIR/files" -type d -empty -delete

# clear metadata
rm -rf "$TRASH_DIR/info"/*
