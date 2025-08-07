#!/bin/sh

set -eu

file="$1"
width="$2"
height="$3"
x="$4"
y="$5"

# Path to the ueberzugpp socket (get this from `ueberzugpp layer`)
socket_path="/tmp/ueberzugpp-$(pgrep -n ueberzugpp).socket"

# Unique identifier per preview
id="yazi_preview"

cleanup() {
    [ -S "$socket_path" ] && printf 'remove [identifier="%s"]\n' "$id" | socat - "$socket_path"
}

# Clean up old preview
trap cleanup EXIT

mime=$(file -Lb --mime-type -- "$file")

case "$mime" in
    image/*)
        [ -S "$socket_path" ] && {
            printf 'add [identifier="%s", path="%s", x=%s, y=%s, width=%s, height=%s, scaling_method="fit_contain"]\n' \
                "$id" "$file" "$x" "$y" "$width" "$height" | socat - "$socket_path"
        }
        ;;
    text/*)
        head -n 100 "$file"
        ;;
    *)
        echo "$mime file"
        ;;
esac

