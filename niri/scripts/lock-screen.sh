#!/usr/bin/env bash
( ( hyprlock ) >/dev/null 2>&1 & ) ; sleep 0.5 ; niri msg action power-off-monitors
