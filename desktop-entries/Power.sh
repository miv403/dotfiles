#!/usr/bin/env bash

options=(
    "󰜺 Cancel"
    " Lock"
    "󰗼 Logout"
    "󰤄 Suspend"
    " Reboot"
    " Power Off"
)

choice=$(printf "%s\n" "${options[@]}" | fuzzel \
    --dmenu \
    --prompt=" > " \
    --lines="${#options[@]}")

case "$choice" in
    "󰜺 Cancel")
        exit 0
        ;;
    " Lock")
        lock-fuzzel.sh
        ;;
    "󰗼 Logout")
        logout-fuzzel.sh
        ;;
    "󰤄 Suspend")
        suspend-fuzzel.sh
        ;;
    " Reboot")
        reboot-fuzzel.sh
        ;;
    " Power Off")
        poweroff-fuzzel.sh
        ;;
    "")
        exit 0
        ;;
    *)
        notify-send "Power Menu" "Unknown option: $choice"
        exit 1
        ;;
esac
