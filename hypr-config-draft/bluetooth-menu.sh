#!/bin/bash
# Simple wofi menu for bluetooth management
# Requires: bluetoothctl, wofi, gawk

status=$(bluetoothctl show | grep "Powered:" | awk '{print $2}')

if [ "$status" == "yes" ]; then
    action=$(echo -e "Turn Off\nConnect Device\nDisconnect Device\nScan" | wofi --dmenu --prompt "Bluetooth (On)")
else
    action=$(echo -e "Turn On" | wofi --dmenu --prompt "Bluetooth (Off)")
fi

case $action in
    "Turn On") bluetoothctl power on ;;
    "Turn Off") bluetoothctl power off ;;
    "Connect Device")
        device=$(bluetoothctl devices | wofi --dmenu --prompt "Select Device")
        [ -z "$device" ] && exit
        mac=$(echo $device | awk '{print $2}')
        bluetoothctl connect $mac
        ;;
    "Disconnect Device")
        device=$(bluetoothctl devices Connected | wofi --dmenu --prompt "Select Device")
        [ -z "$device" ] && exit
        mac=$(echo $device | awk '{print $2}')
        bluetoothctl disconnect $mac
        ;;
    "Scan")
        # Start scanning in background and show wofi to stop it
        bluetoothctl scan on &
        scan_pid=$!
        wofi --dmenu --prompt "Scanning... (Press Esc to Stop)"
        kill $scan_pid
        ;;
esac
