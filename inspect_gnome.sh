#!/bin/bash
# inspect_gnome.sh - Gathers environment details for Hyprland migration
# Target: ThinkPad E470 / Debian / GNOME

OUTPUT_FILE="gnome_session_report.txt"

echo "--- GNOME Session Inspection Report ---" > "$OUTPUT_FILE"
echo "Generated on: $(date)" >> "$OUTPUT_FILE"

echo -e "\n[1] Video & Kernel Modules" >> "$OUTPUT_FILE"
lsmod | grep -E "i915|video|intel" >> "$OUTPUT_FILE"

echo -e "\n[2] Display Scaling & Interface" >> "$OUTPUT_FILE"
{
    echo "Scaling Factor: $(gsettings get org.gnome.desktop.interface scaling-factor)"
    echo "Text Scaling: $(gsettings get org.gnome.desktop.interface text-scaling-factor)"
    echo "Cursor Size: $(gsettings get org.gnome.desktop.interface cursor-size)"
    echo "Color Scheme: $(gsettings get org.gnome.desktop.interface color-scheme)"
} >> "$OUTPUT_FILE"

echo -e "\n[3] Input Peripherals (ThinkPad Touchpad/TrackPoint)" >> "$OUTPUT_FILE"
{
    gsettings list-recursively org.gnome.desktop.peripherals.touchpad
    gsettings list-recursively org.gnome.desktop.peripherals.trackball
    gsettings list-recursively org.gnome.desktop.peripherals.mouse
    gsettings list-recursively org.gnome.desktop.peripherals.keyboard
} >> "$OUTPUT_FILE"

echo -e "\n[4] Active User Services" >> "$OUTPUT_FILE"
systemctl --user list-units --type=service --state=running --no-pager >> "$OUTPUT_FILE"

echo -e "\n[5] Environment Variables (XDG/Wayland Context)" >> "$OUTPUT_FILE"
printenv | grep -E "XDG_SESSION|WAYLAND_DISPLAY|DISPLAY|GTK_|QT_" >> "$OUTPUT_FILE"

echo -e "\n[6] Installed Wayland-related packages (Debian)" >> "$OUTPUT_FILE"
dpkg -l | grep -E "hyprland|waybar|sway|pipewire|xdg-desktop-portal" >> "$OUTPUT_FILE"

echo "Inspection complete. Results saved to: $OUTPUT_FILE"
