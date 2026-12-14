#!/usr/bin/env bash
sh -c 'printf "Cancel\nSuspend\n" | fuzzel --dmenu --prompt="Confirm Suspend? " --lines=2 | grep -qx "Suspend" && systemctl suspend'
