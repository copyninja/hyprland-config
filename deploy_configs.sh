#!/bin/bash
# Deployment script for Hyprland configuration drafts

DRAFT_DIR="/home/vasudev/Documents/personal/gemini-cli-projects/hyprland-config/hypr-config-draft"
CONFIG_DIR="/home/vasudev/.config/hypr"
WAYBAR_DIR="/home/vasudev/.config/waybar"

echo "--- Deploying Configs ---"

# Backup existing configs
echo "Backing up existing configs to ~/backup_hypr_$(date +%Y%m%d_%H%M%S)..."
mkdir -p ~/backup_hypr_$(date +%Y%m%d_%H%M%S)
cp -r $CONFIG_DIR/* ~/backup_hypr_$(date +%Y%m%d_%H%M%S)/ 2>/dev/null
cp -r $WAYBAR_DIR/* ~/backup_hypr_$(date +%Y%m%d_%H%M%S)/ 2>/dev/null

# Copy drafts
echo "Deploying drafts..."
cp $DRAFT_DIR/*.conf $CONFIG_DIR/ 2>/dev/null || true
cp $DRAFT_DIR/*.lua $CONFIG_DIR/ 2>/dev/null || true
cp $DRAFT_DIR/*.png $CONFIG_DIR/ 2>/dev/null || true
cp $DRAFT_DIR/waybar/config $WAYBAR_DIR/config
cp $DRAFT_DIR/waybar/style.css $WAYBAR_DIR/style.css

# Deploy scripts to ~/.local/bin/
echo "Deploying scripts to ~/.local/bin/..."
mkdir -p ~/.local/bin
cp $DRAFT_DIR/*.sh ~/.local/bin/
chmod +x ~/.local/bin/*.sh

# Reload Hyprland and Waybar
echo "Reloading configurations..."
hyprctl -i 0 reload 2>/dev/null || hyprctl reload || true
pkill -USR2 waybar || (pkill waybar; waybar &)
pkill hyprpaper; hyprpaper &

echo "--- Deployment Complete ---"
echo "Note: Super+L should now lock your screen."
