#!/bin/bash
# Touche lune : ouvre / ferme la notice du clavier
# Dans la notice : ↓ ou → = couche suivante, ↑ ou ← = couche précédente, Échap ou q = fermer
d="$HOME/.config/sway/notice"
if pgrep -f "$d/1-base.png" >/dev/null; then
    pkill -f "$d/1-base.png"
else
    imv -c 'bind <Up> prev' -c 'bind <Left> prev' -c 'bind <Down> next' -c 'bind <Right> next' -c 'bind <Escape> quit' \
        "$d/1-base.png" "$d/2-sym.png" "$d/3-fn.png" &
fi
