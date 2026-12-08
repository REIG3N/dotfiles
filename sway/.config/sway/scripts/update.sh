#!/usr/bin/env bash
# mise a jour complete du systeme, lancee au demarrage de sway sur le workspace 1

"$HOME/.local/bin/sysupdate" --noconfirm

# si le noyau a ete mis a jour, les modules du noyau en cours n'existent plus sur le disque
if [ ! -d "/usr/lib/modules/$(uname -r)" ]; then
    echo
    echo "Noyau mis a jour : redemarre avant d'utiliser Docker."
fi

echo
read -rp "Entree pour fermer..."
