# Hyprland Configuration for ThinkPad E470

A minimalist, high-performance Wayland environment tailored for Debian and older hardware (i5-7200U). Focused on "anti-gravity" (zero bloat) and efficiency, especially for Emacs users.

## 🚀 Key Features
- **Performance Optimized**: Blur disabled and animations minimized to save GPU cycles.
- **Emacs-Centric**: Dedicated bindings for `emacsclient`.
- **ThinkPad Tweaks**: Caps Lock remapped to Control; TrackPoint/Touchpad optimized.
- **Modern Stack**: 
  - `waybar`: Status bar with system icons.
  - `hyprlock` & `hypridle`: Modern, battery-conscious locking.
  - `cliphist`: Clipboard history with `wofi` integration.
  - `grim` & `slurp`: Area and full-screen screenshots.

## ⌨️ Essential Keybindings
The `MainMod` is set to **SUPER** (Windows Key).

| Binding | Action |
|---------|--------|
| `Super + Return` | Open `foot` terminal |
| `Super + Q` | Kill active window |
| `Super + E` | Open Emacs client |
| `Super + R` | Application Launcher (`wofi`) |
| `Super + H` | Clipboard History (`wofi`) |
| `Super + L` | Manual Screen Lock |
| `Super + F` | Toggle Fullscreen |
| `Super + V` | Toggle Floating |
| `Print` | Capture Full Screen to Clipboard |
| `Super + Shift + S` | Capture Area to Clipboard |
| `Super + Arrow Keys` | Move Focus |
| `Super + 1-5` | Switch Workspaces |
| `Super + M` | Exit Hyprland |

##  Bluetooth Management
- **Status Bar**: Left-click the Bluetooth icon to power ON, right-click to power OFF.
- **Discovery**: Run `./hypr-config-draft/bluetooth-menu.sh` for a wofi-based menu to scan and connect to devices.

## 📦 Installation & Deployment
1. Install dependencies using `./install_utils.sh`.
2. Review drafts in `./hypr-config-draft/`.
3. Deploy to your system using `./deploy_configs.sh`.

## 🛠 Project Structure
- `hypr-config-draft/`: Source of truth for configurations.
- `MEMORY.md`: Tracks session progress and applied fixes.
- `start-hyprland.sh`: Session wrapper for environment and agent sync.

## 🛠 Scaling for High-Performance Workstations
While optimized for the i5-7200U, this configuration can be scaled for high-end workstations with more RAM and dedicated GPUs:

### 1. HiDPI / 4K Displays
For high-resolution monitors, adjust the `monitor` line in `hyprland.conf`. A scaling factor of `1.5` or `2` is often preferred:
```hyprlang
# monitor=name,resolution,position,scale
monitor=,preferred,auto,1.5
```

### 2. Re-enabling Visual Effects
On machines with dedicated GPUs, you can re-enable blurring and shadows without performance hits:
```hyprlang
decoration {
    rounding = 10
    drop_shadow = true
    shadow_range = 4
    
    blur {
        enabled = true
        size = 3
        passes = 1
    }
}
```

### 3. Snappier Animations
Higher-end hardware can handle more complex or faster animations. Decrease the duration (second parameter) for a "faster" feel:
```hyprlang
animations {
    animation = windows, 1, 2, myBezier
    animation = workspaces, 1, 1.5, default
}
```

### 4. Waybar High-Frequency Updates
On systems with plenty of RAM/CPU, you can decrease the update interval for modules like CPU and Memory in `waybar/config` for real-time monitoring (e.g., set `"interval": 1`).

## 🛠 Scaling for High-Performance Workstations
If moving this configuration to a more powerful machine (e.g., Ryzen 9, 32GB+ RAM, 4K Monitor), consider these adjustments:

### 1. Visual Fidelity
Re-enable eye-candy in `hyprland.conf`:
```hyprlang
decoration {
    blur {
        enabled = true
        passes = 3
        new_optimizations = true
    }
}
```

### 2. High-Resolution (HiDPI) Scaling
Adjust your monitor line in `hyprland.conf` for 4K displays:
```hyprlang
monitor=,highres,auto,2 # Use 1.5 or 2 for scaling
```

### 3. Faster Animations
On modern GPUs, you can increase animation speed for a "snappier" feel:
```hyprlang
animations {
    animation = windows, 1, 2, myBezier # Lower value = faster
}
```

### 4. Memory-Intensive Apps
The default configuration is designed to save RAM, but on high-spec machines, you may want to increase `cliphist` capacity or enable more intensive Waybar modules like `custom/media` (MPRIS).
