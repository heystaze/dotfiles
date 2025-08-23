#!/bin/bash

MODE_FILE="$HOME/.config/waybar/current_mode"
[ ! -f "$MODE_FILE" ] && echo "performance" > "$MODE_FILE"
CURRENT_MODE=$(cat "$MODE_FILE")

# Handle left-click to toggle mode
if [[ $1 == "toggle" ]]; then
    case "$CURRENT_MODE" in
        performance) NEXT_MODE="balance_performance" ;;
        balance_performance) NEXT_MODE="power" ;;
        power) NEXT_MODE="performance" ;;
        *) NEXT_MODE="performance" ;;
    esac
    echo "$NEXT_MODE" > "$MODE_FILE"
    tlp setcpu "$NEXT_MODE" &>/dev/null
fi

# Output icon only
case "$CURRENT_MODE" in
    performance) ICON="⚡" ;;
    balance_performance) ICON="󰗑" ;;
    power) ICON="󱐋" ;;
    *) ICON="❓" ;;
esac

# CPU Frequency
FREQ=$(awk '{sum+=$1} END {printf "%.1f", sum/NR/1000}' /sys/devices/system/cpu/cpu*/cpufreq/scaling_cur_freq)

# CPU Temperature (works for most AMD/Intel, fallback: `sensors`)
TEMP=$(sensors | grep -m 1 -Po '[+-]\d+\.\d+°C')

# RAM Usage
USED=$(free -h | awk '/Mem:/ {print $3}')
TOTAL=$(free -h | awk '/Mem:/ {print $2}')
RAM="$USED / $TOTAL"

# GPU (NVIDIA or AMD)
if command -v nvidia-smi &>/dev/null; then
    GPU=$(nvidia-smi --query-gpu=utilization.gpu --format=csv,noheader,nounits | awk '{print $1"%"}')
else
    GPU=$(glxinfo -B | grep "Device" | cut -d ":" -f2- | xargs)
fi

# Gamemode or auto-cpufreq status
if systemctl --user is-active --quiet gamemoded; then
    GAME="🎮 Gamemode: Active"
elif systemctl is-active --quiet auto-cpufreq; then
    GAME="⚙️ auto-cpufreq: Active"
else
    GAME="⏸️ No booster active"
fi

# Final Output
echo "{\"text\":\"$ICON\", \"tooltip\":\"CPU: ${FREQ} MHz\\nTemp: $TEMP\\nRAM: $RAM\\nGPU: $GPU\\n$GAME\"}"
