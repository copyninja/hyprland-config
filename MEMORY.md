# Session Memory: Hyprland Configuration

## Status
- **Hyprland v0.57+ Lua Migration:** Compositor upgraded to v0.57.0 on Debian, deprecating hyprlang `.conf` and strictly requiring Lua-based configs (`hyprland.lua`). Migrated entire configuration draft to `hypr-config-draft/hyprland.lua` using the native `hl.*` API. Verified syntax with `Hyprland --verify-config` (status: `config ok`).
- **Input Mapping:** Preserved mandatory Control/Caps Lock swap (`kb_options = "ctrl:nocaps"`) and touchpad gestures in Lua.
- **Performance Optimizations:** Preserved zero-bloat/low-power settings (blur & shadows disabled) for Intel Core i5-7200U.
- **Autostart & Environment:** All systemd/ibus/polkit/waybar/hypridle/hyprpaper autostarts converted to `hl.on("hyprland.start", ...)` event handlers; environment variables converted to `hl.env(...)`.
- **Deployment Script:** Updated `deploy_configs.sh` to synchronize `*.lua` draft configs to `~/.config/hypr/`.
- **GPG/SSH Agent:** Fixed "Invalid key length" error. Pinentry working via env sync.
- **Clipboard:** `cliphist` + `wofi` configured for history (`Super+H`).
- **Wallpaper:** `hyprpaper.conf` configured to use rasterized SVG (`wallpaper.png`) from the active Debian theme (`ceratopsian-theme`).
- **Environment:** Session wrapper updated for D-Bus/systemd sync and deployed to `~/.local/bin/`.
- **Idle/Lock:** `hypridle` + `hyprlock` fully configured and active.
- **Screenshots:** Configured custom helper script `screenshot.sh` saving to `~/Pictures/Screenshots/`, copying to clipboard via `wl-copy`, and sending a desktop notification with preview. Keybinds updated for `Print`, `Super+Print`, and `Super+Shift+S`.
- **Bluetooth:** `waybar` integration added. `bluetooth-menu.sh` created for device management.
- **Documentation:** `README.md` created with keybindings and feature overview.
- **Workspace Rules:** Alacritty (WS1), Firefox (WS2), and Emacs (WS4) rules applied via `hl.window_rule`.
- **Monitoring:** Optimized telemetry system (`hypr-telemetry.sh`) verified. Self-reporting spikes eliminated; logs now accurately reflect system load.
- **Notifications:** Low battery notification system (`battery-notify.sh`) drafted with systemd timer integration. `mako` added to autostart.
- **Ibus Integration:** `ibus-daemon` and necessary environment variables added to Lua draft.
- **Media Controls:** Keybindings for screen brightness control (`brightnessctl`) and volume adjustment/mute (`wpctl`) configured in the Hyprland Lua draft.

## Next Steps
1. Deploy new Lua configuration draft using `./deploy_configs.sh` upon user confirmation.
2. Verify session reloads cleanly with `hyprctl reload`.

