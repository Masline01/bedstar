#!/bin/sh
cd /home/void/mon-linux-config || exit 1

# 1. Mettre à jour les copies de config et la liste des paquets
mkdir -p etc
cp -f /etc/fstab /etc/hosts /etc/hostname etc/ 2>/dev/null
cp -f ~/.bashrc ~/.profile ~/.xinitrc . 2>/dev/null
xbps-query -m > paquets-installes.txt

# 2. Ajouter, commiter et pousser seulement s'il y a des modifications
if [ -n "$(git status --porcelain)" ]; then
    git add .
    git commit -m "Auto-update $(date '+%Y-%m-%d %H:%M')"
    git push origin main
fi
