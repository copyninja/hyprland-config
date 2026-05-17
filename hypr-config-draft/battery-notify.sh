#!/bin/bash
# battery-notify.sh - Minimalist battery monitor for ThinkPad E470
# Sends notifications via notify-send when battery is low.

# Thresholds
LOW_THRESHOLD=20
CRITICAL_THRESHOLD=10

# Get battery path (usually BAT0 on ThinkPads)
BAT_PATH=$(find /sys/class/power_supply/ -name "BAT*" | head -n 1)

if [ -z "$BAT_PATH" ]; then
    echo "No battery found."
    exit 1
fi

CAPACITY=$(cat "$BAT_PATH/capacity")
STATUS=$(cat "$BAT_PATH/status")

# Only notify if not charging
if [ "$STATUS" != "Charging" ]; then
    if [ "$CAPACITY" -le "$CRITICAL_THRESHOLD" ]; then
        notify-send -u critical -i battery-caution "Critical Battery" "Battery is at ${CAPACITY}%. Plug in now!"
    elif [ "$CAPACITY" -le "$LOW_THRESHOLD" ]; then
        notify-send -u normal -i battery-low "Low Battery" "Battery is at ${CAPACITY}%."
    fi
fi
