#!/bin/bash
# start-hyprland.sh - Session wrapper for Hyprland
# Ensures ssh-agent and gpg-agent are ready for the session.

# --- GPG Agent with SSH Support ---
# Ensure gpg-agent is running with SSH support and set the correct socket
export GPG_TTY=$(tty)
export SSH_AUTH_SOCK=$(gpgconf --list-dirs agent-ssh-socket)
gpg-connect-agent /bye >/dev/null 2>&1

# Export agents to the environment
export GPG_AGENT_INFO

# --- Environment Sync ---
# Export session variables to systemd user session and D-Bus
dbus-update-activation-environment --systemd WAYLAND_DISPLAY DISPLAY XDG_CURRENT_DESKTOP

# Refresh GPG Agent's TTY and Display info
gpg-connect-agent "UPDATESTARTUPTTY" /bye >/dev/null 2>&1

# --- Launch Hyprland ---
# We execute Hyprland directly; SDDM provides the initial session bus on Debian
exec start-hyprland
