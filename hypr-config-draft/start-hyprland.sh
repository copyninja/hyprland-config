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

# --- Launch Hyprland ---
# Using dbus-run-session with the official wrapper to ensure all environment logic is preserved
exec dbus-run-session start-hyprland
