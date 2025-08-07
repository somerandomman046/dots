#!/bin/bash

# Nerd Font Icons
clock_icon=""
calendar_icon=""

# Output time and date in the format: calendar_icon YYYY-MM-DD clock_icon HH:MM
# Also includes Unix timestamp for sorting or other purposes
timestamp=$(date +%s)
formatted_time=$(date +"$calendar_icon %Y-%m-%d $clock_icon %H:%M")

echo "${timestamp}|${formatted_time}"

