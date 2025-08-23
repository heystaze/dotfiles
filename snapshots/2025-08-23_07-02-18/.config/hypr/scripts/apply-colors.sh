#!/bin/zsh

LOG="$HOME/.cache/wallust_post.log"
echo "\n=== $(date) ===" >> $LOG

# Read current wallpaper from waypaper config
IMG=$(grep '^wallpaper' ~/.config/waypaper/config.ini | cut -d '=' -f2- | xargs)
eval IMG="$IMG"
echo "Using image: $IMG" >> $LOG

# Ensure the wallpaper exists
if [ ! -f "$IMG" ]; then
  echo "Wallpaper not found: $IMG" >> $LOG
  exit 1
fi

# Apply wallust colors
wallust pywal -i "$IMG" >> $LOG 2>&1

# Set Kitty colors live (skip if no Kitty is running)
if pgrep -x kitty > /dev/null; then
  kitty @ set-colors --all ~/.cache/wal/colors-kitty.conf >> $LOG 2>&1
fi

# Persist colors
cp ~/.cache/wal/colors-kitty.conf ~/.config/kitty/colors-wallust.conf >> $LOG 2>&1

# Restart waybar
#pkill waybar && waybar &>> $LOG

echo "Finished." >> $LOG
