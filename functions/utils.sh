#!/bin/bash

# Fonctions utilitaires communes

function banner() {
    clear
    echo "======================================"
    echo "        WIFI-DEAUTH by Warisse        "
    echo "======================================"
    echo ""
}

function pause() {
    read -p "Appuie sur Entrée pour continuer..."
}

function main_menu() {
    banner
    echo "1) Sélectionner l'interface Wi-Fi"
    echo "2) Scanner les réseaux"
    echo "3) Lancer une attaque de désauthentification"
    echo "4) Afficher les logs"
    echo "5) Quiter"
    echo ""
    read -p "Choix : " choice
    case $choice in
        1) select_interface && enable_monitor_mode ;;
        2) scan_networks ;;
        3) launch_deauth_attack ;;
        4) show_logs ;;
        5) echo "Au revoir !" && exit 0 ;;
        *) echo "Choix invalide" && pause ;;
    esac
    pause
    main_menu
}

function show_logs() {
    banner
    echo "[*] Contenu du fichier de log :"
    echo "----------------------------------------"
    if [[ -s logs/deauth.log ]]; then
        cat logs/deauth.log
    else
        echo "[!] Aucun log disponible."
    fi
    echo "----------------------------------------"
}
