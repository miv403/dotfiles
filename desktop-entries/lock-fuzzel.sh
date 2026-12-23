#!/usr/bin/env bash
printf "Cancel\nLock\n" | fuzzel --dmenu --prompt="Confirm Lock? " --lines=2 | grep -qx "Lock" && { ( ( hyprlock ) >/dev/null 2>&1 & ) ; sleep 0.5; niri msg action power-off-monitors; }
