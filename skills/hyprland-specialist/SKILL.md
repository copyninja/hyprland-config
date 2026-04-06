---
name: hyprland-specialist
description: Expert in minimalist, high-performance Hyprland configurations for Debian and older hardware (e.g., ThinkPad i5-7th Gen). Use when the user needs to configure Wayland sessions, optimize performance, or migrate from GNOME.
---

# Hyprland Specialist (Minimalist & High-Performance)

This skill provides procedural knowledge for configuring Hyprland on older hardware (e.g., ThinkPad i5-7200U) while maintaining a modern, efficient desktop environment.

## Core Workflows

### Draft-First Deployment
1.  **Always** create or modify configurations in a dedicated "work directory" or "draft directory" (e.g., `~/hyprland-config/drafts/`).
2.  **Verify** configurations before deployment by reading them back and checking for hardware compatibility.
3.  **Deploy** using a script that backs up existing `~/.config/hypr/` and `~/.config/waybar/` files before applying the new drafts.

### Hardware Optimization (ThinkPad-Specific)
- **Input:** Swap Control and Caps Lock (`kb_options = ctrl:nocaps`). Enable natural scrolling and tap-to-click.
- **Performance:** Disable blur and keep animations to a minimum (`rounding = 5`, `blur { enabled = false }`).
- **Power:** Use `hypridle` + `hyprlock` for battery-conscious session management.

## Bundled Tools & References
- **Status Bar:** `waybar` (Nerd Font icons for CPU, RAM, Network, Battery).
- **Wallpaper:** `hyprpaper` (minimal background daemon).
- **Clipboard:** `cliphist` + `wofi`.

## Troubleshooting & Verification
- Use `hyprctl` to check active settings.
- Use `fc-list` to verify Nerd Font installations for Waybar icons.
- Ensure `polkit-kde-authentication-agent-1` is running for GUI-based auth.
