#!/bin/bash

WALLDIR="$HOME/Pictures/wallpapers"

# Pick a random wallpaper
WALLPAPER=$(find "$WALLDIR" -type f \( -iname '*.jpg' -o -iname '*.png' \) | shuf -n 1)

# Set wallpaper with swww
swww img "$WALLPAPER" --transition-type any --transition-duration 2

# Generate colors using pywal
wal -i "$WALLPAPER"

# Link the generated pywal colors.css to Waybar config
#ln -sf "$HOME/.cache/wal/colors.css" "$HOME/.config/waybar/colors.css"

# Reload Waybar
pkill waybar
waybar &
