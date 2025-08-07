#!/bin/bash

clock_script="/home/unknowen/.config/startup/status-detail/status_clock.sh"
battery_script="/home/unknowen/.config/startup/status-detail/status_battery.sh"
weather_script="/home/unknowen/.config/startup/status-detail/status_weather.sh"
network_script="/home/unknowen/.config/startup/status-detail/status_network.sh"

while true; do
    clock_status="$($clock_script | cut -d'|' -f2)"
    battery_status="$($battery_script | cut -d'|' -f2)"
    weather_status="$($weather_script | cut -d'|' -f2)"
    network_status="$($network_script | cut -d'|' -f2)"

    # Add padding to the right of the clock to push the rest to the far right
    padded_clock_status="$(printf '%s%*s' "$clock_status" 51 '')"

    # Final composition: clock centered, rest aligned to right
    xsetroot -name "  $padded_clock_status $weather_status  $network_status  $battery_status  "

    sleep 30
done

