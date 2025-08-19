#!/bin/bash

#!/bin/bash

LOG_FILE="logs/deauth.log"

# Fonction de journalisation professionnelle
function log_event() {
    local level="$1"
    local message="$2"
    local timestamp
    timestamp=$(date "+%Y-%m-%d %H:%M:%S")
    echo "$timestamp [$level] $message" >> "$LOG_FILE"
}

# Journalisation spécifique à une désauthentification
function log_deauth() {
    local bssid="$1"
    local client="$2"
    local type="Global"
    [[ -n "$client" ]] && type="Ciblée"
    log_event "INFO" "Attaque $type | BSSID=$bssid | Client=${client:-All}"
}

