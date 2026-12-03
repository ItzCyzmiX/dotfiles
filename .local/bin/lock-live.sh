#!/bin/sh
pidof hyprlock >/dev/null && exit 0

MONITOR="${HYPRLOCK_MONITOR:-$(hyprctl monitors -j | jq -r '.[0].name')}"
VIDEO="${1:-${XDG_VIDEOS_DIR:-$HOME/Videos}/wallpapers/lock.mp4}"

mpvpaper -vs -o "no-audio loop hwdec=auto" --layer overlay "$MONITOR" "$VIDEO" &
VID=$!
trap 'kill $VID 2>/dev/null' EXIT

# wait up to ~3s for the overlay layer to appear
for i in $(seq 1 30); do
    hyprctl layers | grep -qi mpvpaper && break
    sleep 0.08
done

hyprlock --immediate-render --no-fade-in
