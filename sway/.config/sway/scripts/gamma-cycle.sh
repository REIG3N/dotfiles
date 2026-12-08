#!/bin/bash
# Température de couleur via sunsetr (une seule config, on bascule son mode).
#   gamma-cycle.sh            -> clic molette droite : bascule Auto (geo) <-> Manuel (static)
#   gamma-cycle.sh -200|+200  -> clic maintenu + rotation : passe en Manuel et ajuste
#   gamma-cycle.sh set 3500   -> boutons Waybar : passe en Manuel à cette valeur
cfg="$HOME/.config/sunsetr/sunsetr.toml"
state="$HOME/.cache/gamma-temp"
cur=$(cat "$state" 2>/dev/null || echo 2500)
pkill -x gammastep 2>/dev/null
pgrep -x sunsetr >/dev/null || { sunsetr >/dev/null 2>&1 & disown; sleep 1; }
mode=$(grep -m1 '^transition_mode' "$cfg" | cut -d'"' -f2)

case "$1" in
    "")
        if [ "$mode" = static ]; then
            sunsetr set transition_mode=geo >/dev/null 2>&1; msg="Auto (géo)"
        else
            sunsetr set transition_mode=static static_temp="$cur" >/dev/null 2>&1; msg="Manuel (${cur}K)"
        fi
        notify-send -t 1200 "Température" "$msg" 2>/dev/null
        exit 0 ;;
    set) new=$2 ;;
    *) new=$(( cur + $1 )) ;;
esac
[ "$new" -lt 1000 ] && new=1000; [ "$new" -gt 6500 ] && new=6500
echo "$new" > "$state"
sunsetr set transition_mode=static static_temp="$new" >/dev/null 2>&1
exit 0
