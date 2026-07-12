# Session Memory: Hyprland Configuration

## Status
- **Hyprland:** **Fully Deployed** custom session. Manual lock (Super+L) added. Fixed warnings for deprecated `dwindle:pseudotile` and updated `togglesplit` dispatcher to `layoutmsg, togglesplit` for Hyprland v0.55+.
- **GPG/SSH Agent:** Fixed "Invalid key length" error. Pinentry working via env sync.
- **Clipboard:** `cliphist` + `wofi` configured for history (`Super+H`).
- **Wallpaper:** `hyprpaper.conf` configured to use rasterized SVG (`wallpaper.png`) from the active Debian theme (`ceratopsian-theme`) since `hyprpaper` does not support SVG format directly.
- **Environment:** Session wrapper updated for D-Bus/systemd sync and deployed to `~/.local/bin/`.
- **Idle/Lock:** `hypridle` + `hyprlock` fully configured and active.
- **Screenshots:** Configured custom helper script `screenshot.sh` saving to `~/Pictures/Screenshots/`, copying to clipboard via `wl-copy`, and sending a desktop notification with preview. Keybinds updated for `Print`, `Super+Print`, and `Super+Shift+S`.
- **Bluetooth:** `waybar` integration added. `bluetooth-menu.sh` created for device management.
- **Documentation:** `README.md` created with keybindings and feature overview.
- **Workspace Rules:** Alacritty (WS1), Firefox (WS2), and Emacs (WS4) rules applied.
- **Monitoring:** Optimized telemetry system (`hypr-telemetry.sh`) verified. Self-reporting spikes eliminated; logs now accurately reflect system load (Firefox/WebExtensions identified as primary consumers).
- **Notifications:** Low battery notification system (`battery-notify.sh`) drafted with systemd timer integration. `mako` added to autostart.
- **Ibus Integration:** `ibus-daemon` and necessary environment variables added to `hyprland.conf` draft. `Super+Space` verified for input switching.
- **Media Controls:** Keybindings for screen brightness control (`brightnessctl`) and volume adjustment/mute (`wpctl`) configured in the Hyprland draft.

## Next Steps
1. Deploy new drafts using `./deploy_configs.sh`.
2. Verify `mako` is installed on the system (`sudo apt install mako-notifier`).
3. Verify `ibus` and desired input engines (e.g., `ibus-m17n`, `ibus-libpinyin`) are installed.

