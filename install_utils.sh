#!/bin/bash
# install_utils.sh - Installs necessary Hyprland/Waybar utilities for Debian

echo "Updating package lists..."
sudo apt update

echo "Installing Hyprland utilities..."
sudo apt install -y \
    waybar \
    hyprpaper \
    hyprlock \
    hypridle \
    wofi \
    foot \
    brightnessctl \
    playerctl \
    fonts-font-awesome \
    fonts-jetbrains-mono \
    grim \
    slurp

echo "All utilities installed successfully!"
