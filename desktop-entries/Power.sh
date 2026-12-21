#!/usr/bin/env bash

options=(
    "Suspend"
    "Lock"
    "Power Off"
    "Reboot"
    "Cancel"
)

choice=$(printf "%s\n" "${options[@]}" | fuzzel \
    --dmenu \
    --prompt="Power > " \
    --lines="${#options[@]}")

case "$choice" in
    "Suspend")
        ( ( hyprlock ) >/dev/null 2>&1 & ) ; sleep 0.5 ; systemctl suspend
        ;;
    "Lock")
        ( ( hyprlock ) >/dev/null 2>&1 & ) ; sleep 0.5 ; niri msg action power-off-monitors
        ;;
    "Power Off")
        systemctl poweroff
        ;;
    "Reboot")
        systemctl reboot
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
