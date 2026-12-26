#!/bin/bash
# osd-notify.sh - Minimalist volume/brightness control with mako OSD feedback

set -u

notify_volume() {
    local status vol pct
    status=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ 2>/dev/null) || return 1
    vol=$(awk '{printf "%d", $2 * 100 + 0.5}' <<< "$status")
    if [[ "$status" == *"[MUTED]"* ]]; then
        notify-send -a "osd" -t 1500 \
            -h string:x-canonical-private-synchronous:volume \
            -h int:value:0 \
            "Volume: Muted (${vol}%)"
    else
        pct=$(( vol > 100 ? 100 : vol ))
        notify-send -a "osd" -t 1500 \
            -h string:x-canonical-private-synchronous:volume \
            -h int:value:"$pct" \
            "Volume: ${vol}%"
    fi
}

notify_mic() {
    local status
    status=$(wpctl get-volume @DEFAULT_AUDIO_SOURCE@ 2>/dev/null) || return 1
    if [[ "$status" == *"[MUTED]"* ]]; then
        notify-send -a "osd" -t 1500 \
            -h string:x-canonical-private-synchronous:mic \
            "Microphone: Muted"
    else
        notify-send -a "osd" -t 1500 \
            -h string:x-canonical-private-synchronous:mic \
            "Microphone: Unmuted"
    fi
}

notify_brightness() {
    local cur max pct
    cur=$(brightnessctl get 2>/dev/null) || return 1
    max=$(brightnessctl max 2>/dev/null) || return 1
    pct=$(( cur * 100 / max ))
    notify-send -a "osd" -t 1500 \
        -h string:x-canonical-private-synchronous:brightness \
        -h int:value:"$pct" \
        "Brightness: ${pct}%"
}

case "${1:-}" in
    vol-up)
        wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+ && notify_volume
        ;;
    vol-down)
        wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%- && notify_volume
        ;;
    vol-mute)
        wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle && notify_volume
        ;;
    mic-mute)
        wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle && notify_mic
        ;;
    bright-up)
        brightnessctl set 5%+ && notify_brightness
        ;;
    bright-down)
        brightnessctl set 5%- && notify_brightness
        ;;
    *)
        echo "Usage: $0 {vol-up|vol-down|vol-mute|mic-mute|bright-up|bright-down}" >&2
        exit 1
        ;;
esac
