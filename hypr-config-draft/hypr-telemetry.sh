#!/bin/bash
# hypr-telemetry.sh - Optimized resource monitor for Hyprland
# Appends JSON-formatted metrics to ~/.cache/hypr-telemetry.log

LOG_FILE="$HOME/.cache/hypr-telemetry.log"
TIMESTAMP=$(date -Iseconds)

# Ensure cache directory exists
mkdir -p "$(dirname "$LOG_FILE")"

# 1. CPU & Load
LOAD=$(uptime | awk -F'load average:' '{ print $2 }' | sed 's/,//g' | xargs)

# 2. Memory & Swap (Consolidated free call)
read -r MEM_INFO SWAP_INFO < <(free -m | awk '/Mem:/ {m=$3"/"$2} /Swap:/ {s=$3"/"$2} END {print m, s}')

# 3. Thermals (Fast /sys read with sensors fallback)
if [ -f /sys/class/thermal/thermal_zone0/temp ]; then
    TEMP=$(awk '{print $1/1000 "°C"}' /sys/class/thermal/thermal_zone0/temp)
elif command -v sensors &> /dev/null; then
    TEMP=$(sensors | awk '/Package id 0/ {print $4}' | tr -d '+')
else
    TEMP="N/A"
fi

# 4. Top Processes (Filter self/ps and consolidate formatting)
# Use a slight buffer (NR>1 and count==3) to skip header and filter telemetry processes
TOP_CPU=$(ps -eo comm,%cpu --sort=-%cpu | awk 'NR>1 && !/hypr-telemetry|ps/ {printf "%s: %s: ", $1, $2; count++} count==3 {exit}' | sed 's/: $//')
TOP_MEM=$(ps -eo comm,%mem --sort=-%mem | awk 'NR>1 && !/hypr-telemetry|ps/ {printf "%s: %s: ", $1, $2; count++} count==3 {exit}' | sed 's/: $//')

# 5. Build JSON Line
printf '{"time": "%s", "load": "%s", "mem": "%s", "swap": "%s", "temp": "%s", "top_cpu": "%s", "top_mem": "%s"}\n' \
    "$TIMESTAMP" "$LOAD" "$MEM_INFO" "$SWAP_INFO" "$TEMP" "$TOP_CPU" "$TOP_MEM" >> "$LOG_FILE"
