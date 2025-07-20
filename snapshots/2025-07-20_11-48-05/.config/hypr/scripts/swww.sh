#!/bin/zsh

WALLDIR="$HOME/Pictures/wallpapers"
HISTORY_FILE="$HOME/.cache/wallpaper_history"
PAUSE_FILE="$HOME/.cache/swww_paused"
HISTORY_SIZE=5

# Start swww-daemon if not already running
pgrep -x swww-daemon > /dev/null || swww-daemon &

sleep 0.5

pick_new_wallpaper() {
  local used=($(cat "$HISTORY_FILE" 2>/dev/null))
  local all=($(find "$WALLDIR" -type f \( -iname '*.jpg' -o -iname '*.png' \)))
  local choice

  for attempt in {1..20}; do
    choice=$(printf "%s\n" "${all[@]}" | shuf -n 1)
    if ! printf "%s\n" "${used[@]}" | grep -Fxq "$choice"; then
      echo "$choice"
      return
    fi
  done

  echo "$choice"
}

set_wallpaper() {
  [[ -f "$PAUSE_FILE" ]] && return  # Skip if paused

  IMG=$(pick_new_wallpaper)

  swww img "$IMG" \
    --transition-type any \
    --transition-duration 2 \
    --transition-fps 60

  mkdir -p ~/.cache
  echo "$IMG" >> "$HISTORY_FILE"
  tail -n "$HISTORY_SIZE" "$HISTORY_FILE" > "$HISTORY_FILE.tmp" && mv "$HISTORY_FILE.tmp" "$HISTORY_FILE"

  wallust pywal -i "$IMG"

  kitty @ set-colors --all ~/.cache/wal/colors-kitty.conf
  ln -sf ~/.cache/wal/colors-kitty.conf ~/.config/kitty/colors-wallust.conf

 # Optional: Notify
  notify-send "Wallpaper: $(basename "$IMG")"

  pkill waybar && waybar &
}

toggle_pause() {
  if [[ -f "$PAUSE_FILE" ]]; then
    rm "$PAUSE_FILE"
    notify-send "Wallpaper change resumed"
    set_wallpaper  # immediately change wallpaper when resumed
  else
    touch "$PAUSE_FILE"
    notify-send "Wallpaper change paused"
  fi
}

# Support toggle via CLI
[[ "$1" == "--toggle" ]] && toggle_pause && exit

[[ "$1" == "--status" ]] && {
  if [[ -f "$PAUSE_FILE" ]]; then
    echo '{"text": "󰏤", "tooltip": "Paused"}'
  else
    echo '{"text": "󰐊", "tooltip": "Running"}'
  fi
  exit
}

# Initial wallpaper
set_wallpaper

# Loop every 10 minutes
while true; do
  sleep 600
  set_wallpaper
done
