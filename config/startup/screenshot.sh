#!/bin/sh

# Screenshot destination
DIR="$HOME/screenshots/images"
mkdir -p "$DIR"
FILE="$DIR/screenshot-$(date +%Y-%m-%d_%H-%M-%S).png"

# Take screenshot
if ! scrot -s "$FILE"; then
  notify-send -t 3000 "Screenshot failed"
  exit 1
fi

# Copy to clipboard
xclip -selection clipboard -t image/png -i "$FILE"

# Load wal colors
COLOR_FILE="$HOME/.cache/wal/colors"
bg=$(sed -n '1p' "$COLOR_FILE")
fg=$(sed -n '2p' "$COLOR_FILE")
sb=$(sed -n '5p' "$COLOR_FILE")
sf="$bg"

# Ask user if they want to save it (default: No)
CHOICE=$(printf "No\nYes" | dmenu -i \
  -fn 'CaskaydiaMonoNerdFontMono-Bold:size=15' \
  -nb "$bg" -nf "$fg" -sb "$sb" -sf "$sf" \
  -p "Save screenshot?")

# Act based on selection (default is No if nothing is chosen)
if [ "$CHOICE" = "Yes" ]; then
  notify-send -t 4000 "Screenshot saved and copied" "$FILE"
else
  rm "$FILE"
  notify-send -t 4000 "Screenshot copied but not saved"
fi
