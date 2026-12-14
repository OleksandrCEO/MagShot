#!/usr/bin/env bash
# deps: spectacle wl-clipboard

# --- CONFIGURATION ---
TEMP_DIR="/tmp/magshot"
mkdir -p "$TEMP_DIR"

TIMESTAMP=$(date "+%Y-%m-%d_%H-%M-%S")
FILENAME="Screenshot_${TIMESTAMP}.png"
TEMP_FILE="${TEMP_DIR}/${FILENAME}"

# 1. Launch Spectacle
# -r: Region mode
# -n: No notification
# -b: Background mode (Close after capture)

spectacle -r -n -b -o "$TEMP_FILE"

# Small delay to ensure file is written
sleep 0.4

# 2. No file = user pressed Esc; clipboard stays untouched
if [ -f "$TEMP_FILE" ]; then
    # Copy file URI to clipboard (Primary Goal). Allows multi-pasting into Telegram, Slack, Browser upload forms
    printf "file://%s\n" "$TEMP_FILE" | wl-copy -t text/uri-list
fi
