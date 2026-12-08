#!/bin/bash
sleep 2

swaymsg workspace 1
swaymsg exec zeditor
sleep 2
swaymsg split h
swaymsg exec ghostty
sleep 2

swaymsg workspace 2
swaymsg exec claude
sleep 4
swaymsg "[app_id=claude]" focus
swaymsg split h
swaymsg exec qutebrowser