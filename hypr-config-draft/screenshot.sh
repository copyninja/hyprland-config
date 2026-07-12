#!/bin/bash
# screenshot.sh - Screenshot helper for Hyprland
# Saves screenshot to ~/Pictures/Screenshots, copies to clipboard, and sends a notification.

DIR="${HOME}/Pictures/Screenshots"
mkdir -p "$DIR"

FILENAME="Screenshot_$(date +'%Y-%m-%d_%H-%M-%S').png"
FILEPATH="$DIR/$FILENAME"

if [ "$1" = "--area" ] || [ "$1" = "-s" ]; then
    # Capture area/region
    # If slurp/grim is cancelled or fails, exit gracefully
    if ! grim -g "$(slurp)" "$FILEPATH"; then
        exit 0
    fi
else
    # Capture full screen
    grim "$FILEPATH"
fi

# Copy to clipboard
if [ -f "$FILEPATH" ]; then
    wl-copy < "$FILEPATH"
    # Send notification with the captured image as the icon
    notify-send "Screenshot Captured" "Saved to Screenshots/\n$FILENAME" -i "$FILEPATH" -a "Screenshot"
fi
