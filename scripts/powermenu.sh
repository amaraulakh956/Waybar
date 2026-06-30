#!/bin/bash

options="⏻  Shutdown\n  Reboot\n  Logout\n  Lock"

chosen=$(echo -e "$options" | rofi -dmenu -i -p "Power Menu" -theme-str 'window {width: 300px;}')

case "$chosen" in
    "⏻  Shutdown")
        systemctl poweroff 2>/dev/null || poweroff
        ;;
    "  Reboot")
        systemctl reboot 2>/dev/null || reboot
        ;;
    "  Logout")
        hyprctl dispatch exit
        ;;
    "  Lock")
        hyprlock
        ;;
esac
