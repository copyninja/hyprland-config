-- hyprland.lua - Lua configuration for Hyprland v0.57+
-- Target: ThinkPad E470 (Debian GNU/Linux)
-- Optimized for anti-gravity performance (i5-7200U) and Emacs workflows.

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("GTK_IM_MODULE", "ibus")
hl.env("QT_IM_MODULE", "ibus")
hl.env("XMODIFIERS", "@im=ibus")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-------------------
---- AUTOSTART ----
-------------------
hl.on("hyprland.start", function ()
    hl.exec_cmd("/usr/lib/x86_64-linux-gnu/libexec/polkit-kde-authentication-agent-1")
    hl.exec_cmd("mako")
    hl.exec_cmd("waybar")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("ibus-daemon -rxRd")
end)

------------------
---- MONITORS ----
------------------
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = 1,
})

---------------
---- INPUT ----
---------------
hl.config({
    input = {
        kb_layout = "us",
        kb_options = "ctrl:nocaps", -- Mandatory ThinkPad swap: Control and Caps Lock
        follow_mouse = 1,
        touchpad = {
            natural_scroll = true,
            tap_to_click = true,
            disable_while_typing = true,
        },
        sensitivity = 0, -- -1.0 to 1.0, 0 means no modification.
    },
})

-----------------
---- GENERAL ----
-----------------
hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 10,
        border_size = 2,
        col = {
            active_border   = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
            inactive_border = "rgba(595959aa)",
        },
        layout = "dwindle",
    },
})

--------------------
---- DECORATION ----
--------------------
hl.config({
    decoration = {
        rounding = 5,
        blur = {
            enabled = false, -- Disabled for i5-7200U GPU cycle savings
        },
        shadow = {
            enabled = false, -- Disabled for zero bloat and lower memory/power consumption
        },
    },
})

--------------------
---- ANIMATIONS ----
--------------------
hl.config({
    animations = {
        enabled = true,
    },
})

hl.curve("myBezier", { type = "bezier", points = { {0.05, 0.9}, {0.1, 1.05} } })

hl.animation({ leaf = "windows",    enabled = true, speed = 3, bezier = "myBezier" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3, bezier = "default", style = "popin 80%" })
hl.animation({ leaf = "border",     enabled = true, speed = 5, bezier = "default" })
hl.animation({ leaf = "fade",       enabled = true, speed = 3, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 2, bezier = "default" })

-----------------
---- LAYOUTS ----
-----------------
hl.config({
    dwindle = {
        preserve_split = true,
    },
})

--------------
---- MISC ----
--------------
hl.config({
    misc = {
        force_default_wallpaper = 0, -- Disable anime mascot
        disable_hyprland_logo   = true,
    },
})

----------------------
---- WINDOW RULES ----
----------------------
hl.window_rule({
    name  = "alacritty-ws1",
    match = { class = "^(Alacritty)$" },
    workspace = 1,
})

hl.window_rule({
    name  = "firefox-ws2",
    match = { class = "^(firefox)$" },
    workspace = 2,
})

hl.window_rule({
    name  = "emacs-ws4",
    match = { class = "^(Emacs)$" },
    workspace = 4,
})

---------------------
---- KEYBINDINGS ----
---------------------
local mainMod = "SUPER"

-- Basics & System
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("loginctl lock-session")) -- Manual lock
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd("foot"))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + M", hl.dsp.exit())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("emacsclient -c -a 'emacs'"))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + H", hl.dsp.exec_cmd("cliphist list | wofi --dmenu | cliphist decode | wl-copy"))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen(0)) -- True fullscreen
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen(1)) -- Maximize (keeps bar visible)
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("wofi --show drun"))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))

local home = os.getenv("HOME")

-- Brightness Controls (brightnessctl + mako OSD)
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd(home .. "/.local/bin/osd-notify.sh bright-up"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(home .. "/.local/bin/osd-notify.sh bright-down"), { locked = true, repeating = true })

-- Volume & Mute Controls (wpctl + mako OSD)
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(home .. "/.local/bin/osd-notify.sh vol-up"),   { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(home .. "/.local/bin/osd-notify.sh vol-down"), { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd(home .. "/.local/bin/osd-notify.sh vol-mute"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd(home .. "/.local/bin/osd-notify.sh mic-mute"), { locked = true, repeating = true })

-- Screenshots
hl.bind("Print",                   hl.dsp.exec_cmd(home .. "/.local/bin/screenshot.sh"))
hl.bind(mainMod .. " + Print",     hl.dsp.exec_cmd(home .. "/.local/bin/screenshot.sh --area"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(home .. "/.local/bin/screenshot.sh --area"))

-- Focus Navigation
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Workspace Navigation (1-10, plus dynamic e+1/e-1 and empty)
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end
hl.bind(mainMod .. " + bracketright", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + bracketleft",  hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + N",            hl.dsp.focus({ workspace = "empty" }))
hl.bind(mainMod .. " + SHIFT + N",    hl.dsp.window.move({ workspace = "empty" }))

-- Mouse Window Actions (Drag / Resize)
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
