#!/bin/bash

CONFIG="$HOME/.config/wallust/wallust.toml"
ROFI="rofi -dmenu -p"
NOTIFY="notify-send Wallust"

# --- Options ---
palette_menu() {
  printf "%s\n" "dark16" "harddark16" "softdark16" "light16" "softlight16" "Back" | $ROFI "Palette"
}

colorspace_menu() {
  printf "%s\n" "lch" "lab" "lchmixed" "labmixed" "Back" | $ROFI "Color Space"
}

backend_menu() {
  printf "%s\n" "resized" "kmeans" "full" "fastresize" "thumb" "wal" "Back" | $ROFI "Backend"
}

threshold_menu() {
  printf "%s\n" "5" "10" "15" "25" "30" "Back" | $ROFI "Threshold"
}

main_menu() {
  printf "%s\n" "Palette" "Color Space" "Backend" "Threshold" "Exit" | $ROFI "Wallust Setting"
}

apply_wallust() {
  current_wall=$(grep "^wallpaper" ~/.config/waypaper/config.ini | cut -d '=' -f2- | xargs)
  eval current_wall="$current_wall"
  wallust pywal -i "$current_wall"
  $NOTIFY "Applied changes"
}

# --- Logic ---
while true; do
  main_choice=$(main_menu) || exit

  case "$main_choice" in
    "Palette")
      while true; do
        val=$(palette_menu) || break
        [ "$val" = "Back" ] && break
        sed -i "s/^palette = \".*\"/palette = \"$val\"/" "$CONFIG"
        $NOTIFY "Palette → $val"
        apply_wallust
      done
      ;;
    "Color Space")
      while true; do
        val=$(colorspace_menu) || break
        [ "$val" = "Back" ] && break
        sed -i "s/^color_space = \".*\"/color_space = \"$val\"/" "$CONFIG"
        $NOTIFY "Color Space → $val"
        apply_wallust
      done
      ;;
    "Backend")
      while true; do
        val=$(backend_menu) || break
        [ "$val" = "Back" ] && break
        sed -i "s/^backend = \".*\"/backend = \"$val\"/" "$CONFIG"
        $NOTIFY "Backend → $val"
        apply_wallust
      done
      ;;
    "Threshold")
      while true; do
        val=$(threshold_menu) || break
        [ "$val" = "Back" ] && break
        sed -i "s/^threshold = .*/threshold = $val/" "$CONFIG"
        $NOTIFY "Threshold → $val"
        apply_wallust
      done
      ;;
    "Exit")
      break
      ;;
    *)
      break
      ;;
  esac
done
