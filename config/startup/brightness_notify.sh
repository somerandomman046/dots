#!/bin/bash

# Brightness data
BRIGHTNESS_PATH="/sys/class/backlight"
BACKLIGHT_DIR=$(ls "$BRIGHTNESS_PATH" | head -n 1)
CURRENT=$(cat "$BRIGHTNESS_PATH/$BACKLIGHT_DIR/brightness")
MAX=$(cat "$BRIGHTNESS_PATH/$BACKLIGHT_DIR/max_brightness")
PERCENT=$(( CURRENT * 100 / MAX ))

# Bar design
CAP_START_ZERO=""
CAP_START_NORMAL=""
CAP_END_NORMAL=""
CAP_END_FULL=""
BLOCK_FILLED=""
BLOCK_EMPTY=""
BAR_LENGTH=20  # each block = 5%

FILLED=$(( PERCENT / 5 ))
BAR=""

# Start cap
if [ "$PERCENT" -eq 0 ]; then
    BAR="$CAP_START_ZERO"
else
    BAR="$CAP_START_NORMAL"
fi

# Blocks
for ((i=1; i<=BAR_LENGTH; i++)); do
    if [ "$i" -le "$FILLED" ]; then
        BAR+="$BLOCK_FILLED"
    else
        BAR+="$BLOCK_EMPTY"
    fi
done

# End cap
if [ "$PERCENT" -ge 100 ]; then
    BAR+="$CAP_END_FULL"
else
    BAR+="$CAP_END_NORMAL"
fi

# Message
PERCENT_PADDED=$(printf "%3s" "$PERCENT")
MSG="󰃠 : ${PERCENT_PADDED}%   $BAR"

# Send notification
notify-send -t 1500 -r 5556 "$MSG"

