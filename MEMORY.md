# Session Memory: Hyprland Configuration

## Status
- **Hyprland:** Core configuration draft created in `hypr-config-draft/`.
- **Wallpaper:** `hyprpaper.conf` deployed to `~/.config/hypr/` using the new block-based format.
- **Environment:** Fixed. Stale lock files cleared, `$HYPRLAND_INSTANCE_SIGNATURE` synced, and `hyprctl` utilities now responsive.
- **Input:** ThinkPad TrackPoint/Touchpad detected; `ctrl:nocaps` confirmed active.
- **Performance:** "Anti-gravity" optimizations applied (blur/animations disabled).

## Key Artifacts
- `hypr-config-draft/hyprland.conf`: Draft config for ThinkPad E470.
- `hypr-config-draft/waybar/`: Status bar configuration.

## Hardware Notes
- **CPU:** Intel i5-7200U (minimalist config required).
- **RAM:** 12GB (minimizing background services).
- **Touchpad:** `synps/2-synaptics-touchpad` (Natural scroll/tap-to-click enabled).
- **TrackPoint:** `tpps/2-ibm-trackpoint` (Sensitivity tuned).

## Next Steps
1. Finalize `waybar` configuration (confirming font-awesome icons).
2. Set up `hyprlock` (lockscreen) and `hypridle`.
3. Deploy drafts to `~/.config/hypr/`.
