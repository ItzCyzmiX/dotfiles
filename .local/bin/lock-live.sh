#!/bin/sh
pidof hyprlock >/dev/null && exit 0

mpvpaper -vs -o "no-audio loop hwdec=auto" --layer overlay eDP-1 /home/cyzmix/Videos/wallpapers/lock.mp4 &
VID=$!
trap 'kill $VID 2>/dev/null' EXIT

# wait up to ~3s for the overlay layer to appear
for i in $(seq 1 30); do
    hyprctl layers | grep -qi mpvpaper && break
    sleep 0.08
done

hyprlock --immediate-render --no-fade-in