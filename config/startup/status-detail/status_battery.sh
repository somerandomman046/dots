#!/bin/bash

# Discharging Icons (low to full)
discharging_icons=("󱃍" "󰁻" "󰁼" "󰁾" "󰂂" "󰁹")

# Charging icon (same for all levels)
charging_icon="󰂄"

# Get battery percentage
battery_percent=$(cat /sys/class/power_supply/BAT*/capacity)

# Get charging status: Charging, Discharging, or Full
battery_status=$(cat /sys/class/power_supply/BAT*/status)

# If charging, use single icon
if [ "$battery_status" = "Charging" ]; then
    icon="$charging_icon"
else
    # Choose icon based on percentage
    if [ "$battery_percent" -le 10 ]; then
        icon="${discharging_icons[0]}"
    elif [ "$battery_percent" -le 30 ]; then
        icon="${discharging_icons[1]}"
    elif [ "$battery_percent" -le 59 ]; then
        icon="${discharging_icons[2]}"
    elif [ "$battery_percent" -le 79 ]; then
        icon="${discharging_icons[3]}"
    elif [ "$battery_percent" -le 94 ]; then
        icon="${discharging_icons[4]}"
    else
        icon="${discharging_icons[5]}"
    fi
fi

# Output: timestamp | icon and percentage
echo "$(date '+%s')|$icon $battery_percent%"

