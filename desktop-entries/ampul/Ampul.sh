#!/usr/bin/env bash

# d = tinytuya.BulbDevice("YOUR_ID", "YOUR_STATIC_IP", "YOUR_KEY", version=3.5)

# 1. Define your menu options in an array
options=(
    "Normal"
    "Night"
    "Power Off"
    "Power On"
)

# 2. Show the menu and capture the selection
#    The --lines flag dynamically matches the number of items
choice=$(printf "%s\n" "${options[@]}" | fuzzel \
    --dmenu \
    --prompt=" > " \
    --lines="${#options[@]}")

# 3. Act on the selection
case "$choice" in
    "Normal")
        ampul-wrapper.sh Ampul-Normal.py
        ;;
    "Night")
        ampul-wrapper.sh Ampul-Night.py
        ;;
    "Power On")
        ampul-wrapper.sh Ampul-Power-On.py
        ;;
    "Power Off")
        ampul-wrapper.sh Ampul-Power-Off.py
        ;;
    "")
        # User pressed Escape or clicked outside the menu
        exit 0
        ;;
    *)
        # Fallback if the user typed a custom string not in the list
        notify-send "Mode Menu" "Unknown option: $choice"
        exit 1
        ;;
esac
