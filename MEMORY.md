# SESSION MEMORY: Hyprland Migration

## 1. System Context (Immutable)
- **Hardware:** Lenovo ThinkPad E470 (Intel i5-7200U, 12GB RAM, Integrated Graphics i915).
- **Distro:** Debian (Linux).
- **Existing DE:** GNOME (Wayland).
- **Keyboard Layout:** Emacs-optimized (Caps Lock -> Control mapping required).
- **Goal:** "Anti-gravity" setup (Zero-bloat, maximize RAM for VS Code/Heavy Apps).

## 2. Progress Status
- [x] Initial GEMINI.md system prompt defined.
- [x] Hardware/Environment inspection completed.
- [x] Base `hyprland.conf` generated (SUPER-only bindings).
- [ ] Input rules (Caps/Ctrl swap) verified.
- [x] Core utilities (Waybar) configured.
- [ ] SWWW (Wallpaper) and Hyprlock configured.
- [ ] Polkit agent for privileged operations integrated.

## 3. Configuration Artifacts
- **Work Directory:** `./hypr-config-draft/`
- **Draft Configs:**
    - `hyprland.conf`: SUPER-based keybindings to avoid Doom Emacs conflicts.
    - `waybar/config`: Performance-conscious bar for i5-7200U.
    - `waybar/style.css`: Minimalist semi-transparent theme.
- **Hardware Tweaks:** 
    - Display: 1920x1080 (assumed), Scaling: 1.0.
    - Touchpad: Natural scroll enabled, Tap-to-click enabled.
    - Graphics: i915 driver active.
    - Optimization: Minimalist animations (i5-7200U).

## 4. Pending Inspections
- [x] Run `gsettings list-recursively` to identify GNOME background services to replicate.
- [x] Check `lsmod | grep -i video` to confirm driver status for Wayland.
- [x] Capture existing display scaling (100% vs 125%) from GNOME session.

## 5. Session Notes
- *Note:* User is a daily rice eater and prefers stability; ensure Debian-stable compatible package names are used in all scripts.
- *Service Note:* Pipewire/Wireplumber are already configured and running.
- *Emacs Note:* Doom Emacs user; ensured all WM bindings use SUPER key to prevent Alt/Ctrl shadowing.
