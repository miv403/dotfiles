#!/usr/bin/env bash
printf "Cancel\nSuspend\n" | fuzzel --dmenu --prompt="Confirm Suspend? " --lines=2 | grep -qx "Suspend" && { ( ( hyprlock ) >/dev/null 2>&1 & ) ; sleep 0.5; systemctl suspend; }
