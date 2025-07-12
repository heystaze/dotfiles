#!/bin/zsh

# Set your wallpapers directory
WALLPAPER_DIR="$HOME/Pictures/wallpapers"

# Choose a random file
WALLPAPER=$(find "$WALLPAPER_DIR" -type f \( -iname "*.jpg" -o -iname "*.png" \) | shuf -n1)

# Apply it using swww
swww img "$WALLPAPER" --transition-type any --transition-duration 1
