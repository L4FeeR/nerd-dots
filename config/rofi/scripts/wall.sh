#!/bin/bash

WALLDIR="$HOME/Pictures/wallpapers"

selected=$(find "$WALLDIR" -type f \
  \( -iname "*.jpg" -o -iname "*.png" -o -iname "*.jpeg" \) \
  | sort \
  | while read -r img; do
        name=$(basename "$img")
        echo -e "$name\x00icon\x1f$img"
    done \
  | rofi -dmenu -p "> " \
      -theme ~/.config/rofi/script-configs/wall.rasi
)

[ -z "$selected" ] && exit 0

wall="$WALLDIR/$selected"

#swww img "$wall" --transition-type grow --transition-duration 1.3
matugen image "$wall" -m dark --source-color-index 0
# matugen image "$wall"

