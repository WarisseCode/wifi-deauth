#!/bin/bash

# wifi-deauth.sh – Outil de désauthentification Wi-Fi (Kali Linux)
# Auteur : Warisse Otchade

function print_help() {
    echo "==================================================="
    echo "               WIFI-DEAUTH v1.0                    "
    echo "     Outil de désauthentification Wi-Fi (Kali)     "
    echo "---------------------------------------------------"
    echo "Usage : sudo wifi-deauth [option]"
    echo ""
    echo "Options disponibles :"
    echo "  --help       Affiche ce message d'aide"
    echo "  (aucune)     Lance le menu interactif"
    echo ""
    echo "Développé par Warisse Otchade"
    echo "https://github.com/WarisseCode"
    echo "==================================================="
}


# Vérifier les privilèges
if [[ $EUID -ne 0 ]]; then
   echo "[!] Ce script doit être exécuté avec sudo ou en tant que root." 
   exit 1
fi

# Traitement des arguments en ligne de commande
if [[ "$1" == "--help" ]]; then
    print_help
    exit 0
fi


# Chargement des modules
source functions/utils.sh
source functions/interface.sh
source functions/scanner.sh
source functions/attack.sh
source functions/logger.sh

# Affichage du menu principal
main_menu
