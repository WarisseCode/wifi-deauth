#!/bin/bash

# Détection et gestion de l’interface réseau Wi-Fi

function select_interface() {
    echo "[*] Recherche des interfaces sans fil..."
    iw dev | grep Interface | awk '{print $2}' | nl
    echo ""
    read -p "Choisis le numéro de l'interface à utiliser : " choice
    iface=$(iw dev | grep Interface | awk '{print $2}' | sed -n "${choice}p")
    if [[ -z "$iface" ]]; then
        echo "[!] Interface invalide."
        exit 1
    fi
    echo "[+] Interface sélectionnée : $iface"
    log_event "INFO" "Interface sélectionnée : $iface"
    export iface
}

function enable_monitor_mode() {
    echo "[*] Activation du mode moniteur..."
    ip link set "$iface" down
    iw "$iface" set monitor control
    ip link set "$iface" up
    echo "[+] Mode moniteur activé sur $iface"
    log_event "INFO" "Mode moniteur activé sur $iface"

}
