#!/bin/bash
# start-hyprland.sh - Session wrapper for Hyprland
# Ensures ssh-agent and gpg-agent are ready for the session.

# --- SSH Agent ---
if ! pgrep -u "$USER" ssh-agent > /dev/null; then
    eval "$(ssh-agent -s)"
fi

# --- GPG Agent ---
# Ensure gpg-agent is running and set up the TTY
export GPG_TTY=$(tty)
gpg-connect-agent /bye >/dev/null 2>&1

# Export agents to the environment
export SSH_AUTH_SOCK
export GPG_AGENT_INFO

# --- Launch Hyprland ---
# Using dbus-run-session to ensure portals and agents communicate correctly
exec dbus-run-session Hyprland
