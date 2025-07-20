#!/bin/zsh

WALLDIR="$HOME/Pictures/wallpapers"
HISTORY_FILE="$HOME/.cache/wallpaper_history"
HISTORY_SIZE=5

# Start swww-daemon if not already running
pgrep -x swww-daemon > /dev/null || swww-daemon &

sleep 0.5

pick_new_wallpaper() {
  local used=($(cat "$HISTORY_FILE" 2>/dev/null))
  local all=($(find "$WALLDIR" -type f \( -iname '*.jpg' -o -iname '*.png' \)))
  local choice

  # Try picking one not in recent history
  for attempt in {1..20}; do
    choice=$(printf "%s\n" "${all[@]}" | shuf -n 1)
    if ! printf "%s\n" "${used[@]}" | grep -Fxq "$choice"; then
      echo "$choice"
      return
    fi
  done

  # Fallback to random if all are recently used
  echo "$choice"
}

set_wallpaper() {
  IMG=$(pick_new_wallpaper)

  # Set wallpaper
  swww img "$IMG" \
    --transition-type any \
    --transition-duration 2 \
    --transition-fps 60

  # Save to history
  mkdir -p ~/.cache
  echo "$IMG" >> "$HISTORY_FILE"
  tail -n "$HISTORY_SIZE" "$HISTORY_FILE" > "$HISTORY_FILE.tmp" && mv "$HISTORY_FILE.tmp" "$HISTORY_FILE"

  # Generate pywal/wallust colors
  wallust pywal -i "$IMG"

  # Update kitty colors live and persist
  kitty @ set-colors --all ~/.cache/wal/colors-kitty.conf
  ln -sf ~/.cache/wal/colors-kitty.conf ~/.config/kitty/colors.conf

  # Restart waybar
  pkill waybar && waybar &
}

# Initial wallpaper
set_wallpaper

# Change every 10 minutes
while true; do
  sleep 600
  set_wallpaper
done
