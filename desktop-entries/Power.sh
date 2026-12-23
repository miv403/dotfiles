#!/usr/bin/env bash

options=(
    "Suspend"
    "Lock"
    "Logout"
    "Power Off"
    "Reboot"
    "Cancel"
)

choice=$(printf "%s\n" "${options[@]}" | fuzzel \
    --dmenu \
    --prompt=" > " \
    --lines="${#options[@]}")

case "$choice" in
    "Suspend")
        suspend-fuzzel.sh
        ;;
    "Lock")
        lock-fuzzel.sh
        ;;
    "Logout")
        logout-fuzzel.sh
        ;;
    "Power Off")
        poweroff-fuzzel.sh
        ;;
    "Reboot")
        reboot-fuzzel.sh
        ;;
    "Cancel")
        exit 0
        ;;
    "")
        exit 0
        ;;
    *)
        notify-send "Power Menu" "Unknown option: $choice"
        exit 1
        ;;
esac
