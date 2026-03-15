# Session Memory: Hyprland Configuration

## Status
- **Hyprland:** Custom session wrapper `start-hyprland.sh` deployed via `/usr/share/wayland-sessions/hyprland-custom.desktop`.
- **GPG/SSH Agent:** Integrated via `gpgconf --list-dirs agent-ssh-socket` in the session wrapper for seamless `ssh-add` support.
- **Wallpaper:** `hyprpaper.conf` deployed with resource-saving tweaks (`ipc = false`).
- **Environment:** SDDM configured to offer "Hyprland (Custom)" session.

## Key Artifacts
- `hypr-config-draft/start-hyprland.sh`: Session wrapper with `gpg-agent` + `dbus-run-session` initialization.
- `hypr-config-draft/hyprland-custom.desktop`: Desktop entry for SDDM integration.
- `hypr-config-draft/hyprland.conf`: Core compositor settings.
- `hypr-config-draft/waybar/`: Performance-tuned status bar.

## Hardware Notes
- **CPU:** Intel i5-7200U (minimalist config required).
- **RAM:** 12GB (minimizing background services).
- **Touchpad:** `synps/2-synaptics-touchpad` (Natural scroll/tap-to-click enabled).
- **TrackPoint:** `tpps/2-ibm-trackpoint` (Sensitivity tuned).

## Next Steps
1. Finalize `waybar` configuration (confirming font-awesome icons).
2. Set up `hyprlock` (lockscreen) and `hypridle`.
3. Deploy drafts to `~/.config/hypr/`.
