picom &
export XCURSOR_SIZE=24
# walrs -i ~/Downloads/wallpapers/6tiwlpll7cd91-1599056942.png
if [ -f ~/.cache/wallpaper ]; then
    WAL=$(cat ~/.cache/wallpaper)
    [ -f "$WAL" ] && walrs -i "$WAL"
fi
numlockx on
sudo brightnessctl set 100%
dunst &
pkill mpd
mpd
#~/.config/startup/dwm-status.sh &
dwmblocks &
exec dwm
