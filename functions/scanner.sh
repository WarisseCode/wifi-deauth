#!/bin/bash

# Scanne les APs et les clients connectés

function scan_networks() {
    echo "[*] Lancement du scan avec airodump-ng..."
    echo "[+] Appuie sur Ctrl+C pour arrêter une fois le réseau ciblé identifié."
    sleep 2
    log_event "INFO" "Scan des réseaux lancé sur l’interface $iface"
    airodump-ng "$iface"
}
