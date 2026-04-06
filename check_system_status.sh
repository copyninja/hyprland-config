#!/bin/bash

echo "--- Hyprlock Version Check ---"
hyprlock --version

echo -e "\n--- Waybar Font Validation ---"
# Check if any Nerd Font is actually registered in fontconfig
fc-list | grep -i "Nerd" | head -n 5 || echo "No Nerd Fonts found. Waybar icons might not render."

echo -e "\n--- Checking for Manual Lock Binding ---"
grep "bind = \$mainMod, L" ~/.config/hypr/hyprland.conf || echo "Manual lock binding (Super+L) is MISSING."

echo -e "\n--- Battery Status (for Waybar verification) ---"
upower -e | grep battery | xargs upower -i | grep -E "state|percentage|time to empty"
