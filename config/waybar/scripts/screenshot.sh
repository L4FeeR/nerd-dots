#!/usr/bin/env bash

DIR="$HOME/Pictures/Screenshots"
mkdir -p "$DIR"

choice=$(printf "󰍹 Fullscreen\n󰆞 Area\n󰍺 Window\n󰅍 Clipboard\n" | rofi -dmenu -i -p "Screenshot")

case "$choice" in
  "󰍹 Fullscreen")
    grimblast save screen "$DIR/$(date +%F_%T).png"
    ;;
  "󰆞 Area")
    grimblast save area "$DIR/$(date +%F_%T).png"
    ;;
  "󰍺 Window")
    grimblast save active "$DIR/$(date +%F_%T).png"
    ;;
  "󰅍 Clipboard")
    grimblast copy area
    ;;
esac

