#!/usr/bin/env bash

op=$(echo -e "󰸯 Lock Screen\n󰤄 Suspend\n󰗽 Log Out\n󰜉 Reboot\n󰐥 Power Off" | rofi -dmenu -p "System:" -i)

case "$op" in
*"Lock Screen") loginctl lock-session ;;
*"Suspend") systemctl suspend ;;
*"Log Out") swaymsg exit ;;
*"Reboot") systemctl reboot ;;
*"Power Off") systemctl poweroff ;;
esac
