# Session Memory: Hyprland Configuration

## Status
- **Hyprland v0.57+ Lua Migration:** **Fully Deployed & Active**. Migrated configuration from legacy `hyprland.conf` to native Lua (`hyprland.lua`). Verified running compositor with zero syntax or IPC errors (`hyprctl -i 0 configerrors` returned empty).
- **Input Mapping:** Confirmed `ctrl:nocaps` Control/Caps Lock swap active (`hyprctl getoption input:kb_options` -> `ctrl:nocaps`). Touchpad gestures and natural scroll active.
- **Performance Optimizations:** Verified `decoration:blur:enabled = false` and shadows disabled for low power / zero bloat on ThinkPad i5-7200U.
- **Keybindings & Dispatchers:** Confirmed all bindings active via `hyprctl binds`: Foot terminal (`Super+Return`), Emacsclient (`Super+E`), lock session (`Super+L`), cliphist (`Super+H`), kill active (`Super+Q`), toggle split (`Super+J`), workspaces 1-10 (`Super+1..9,0`), dynamic workspace cycling (`Super+]`/`Super+[` via `e+1`/`e-1`, `Super+N`/`Super+Shift+N` via `empty`), and multimedia/brightness keys.
- **Autostart & Daemons:** `hl.on("hyprland.start", ...)` hooks configured for polkit, mako, waybar, hypridle, hyprpaper, cliphist, and ibus-daemon.
- **Deployment Script:** `deploy_configs.sh` updated and executed, creating safety backup in `~/backup_hypr_*` and syncing Lua drafts cleanly.
- **Volume & Brightness Feedback (Deployed):** Added `osd-notify.sh` (deployed to `~/.local/bin/osd-notify.sh`) for replacing `mako` OSD notifications via `notify-send`, wired media/brightness keys (plus `XF86AudioMicMute` and 100% volume cap) in `hyprland.lua`, and added the `wireplumber` module to Waybar (`waybar/config` & `waybar/style.css`). Deployed via `deploy_configs.sh` (backup in `~/backup_hypr_20261226_112001`), verified `hyprctl -i 0 configerrors` empty and `waybar` running.
- **Home Manager Flake Integration:** Added `flake.nix` and `home-manager.nix` exporting `homeManagerModules.default` (mapping `hypr-config-draft/` directly to `~/.config/hypr/`, `~/.config/waybar/`, `~/.config/systemd/user/`, and `~/.local/bin/`). Wired `git+file:///home/vasudev/Documents/personal/gemini-cli-projects/hyprland-config` into `~/.config/home-manager/flake.nix` and verified with `home-manager switch --flake ~/.config/home-manager -b backup` (exit 0).

## Next Steps
- After future commits in this repo, run `nix flake update hyprland-config --flake ~/.config/home-manager && home-manager switch --flake ~/.config/home-manager -b backup` to sync changes.

