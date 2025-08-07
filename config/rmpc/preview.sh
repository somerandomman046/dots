#!/bin/sh

# Kill any running ueberzugpp preview layer
pkill -f 'ueberzugpp layer' 2>/dev/null || true

# Wait a moment to ensure it's killed
sleep 0.1

# Start ueberzugpp layer again
ueberzugpp layer --parser bash > /dev/null 2>&1 &

# Trigger media block update in dwmblocks
pkill -RTMIN+5 dwmblocks
