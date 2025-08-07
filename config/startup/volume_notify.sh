#!/bin/bash

SINK="@DEFAULT_SINK@"
MUTE=$(pactl get-sink-mute "$SINK" | awk '{print $2}')
VOL=$(pactl get-sink-volume "$SINK" | grep -oP '\d+%' | head -1 | tr -d '%')
VOL=$(( VOL > 150 ? 150 : VOL ))

# Bar visuals
CAP_START_ZERO=""
CAP_START_NORMAL=""
CAP_END_NORMAL=""
CAP_END_FULL=""
BLOCK_FILLED=""
BLOCK_EMPTY=""
BAR_LENGTH=14

BAR=""
VOL_PADDED=$(printf "%3s" "$VOL")

if [ "$MUTE" = "yes" ] || [ "$VOL" -eq 0 ]; then
    BAR="$CAP_START_ZERO"
    for ((i = 1; i <= BAR_LENGTH; i++)); do
        BAR+="$BLOCK_EMPTY"
    done
    BAR+="$CAP_END_NORMAL"
    
    # Pad "Muted" to match "Volume: xxx%" (which is 12 characters)
    MSG="󰝟 Muted:         $BAR"
else
    FILLED=$(( VOL * BAR_LENGTH / 150 ))
    BAR="$CAP_START_NORMAL"
    for ((i = 1; i <= BAR_LENGTH; i++)); do
        if [ "$i" -le "$FILLED" ]; then
            BAR+="$BLOCK_FILLED"
        else
            BAR+="$BLOCK_EMPTY"
        fi
    done
    END_CAP=$([ "$VOL" -eq 150 ] && echo "$CAP_END_FULL" || echo "$CAP_END_NORMAL")
    BAR+="$END_CAP"

    MSG="󰕾 Volume: ${VOL_PADDED}%   $BAR"
fi

notify-send -t 1500 -r 5555 "$MSG"

