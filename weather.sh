#!/usr/bin/env bash
set -euo pipefail

LOG_FILE="/var/log/weather.log"

log_message() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | sudo tee -a "$LOG_FILE" > /dev/null
}

if [[ -f /etc/default/weather ]]; then
  # shellcheck disable=SC1091
  source /etc/default/weather
fi
CITY=${CITY:-Timisoara}

log_message "[INFO] Starting weather script..."

if ! command -v curl >/dev/null 2>&1; then
  log_message "[INFO] Installing curl..."
  apt-get update -y && apt-get install -y curl
fi

log_message "[INFO] Fetching weather for $CITY..."
WEATHER=$(curl -s "https://wttr.in/${CITY}?format=3")

UPTIME=$(uptime -p)
DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}')

HOSTNAME=$(hostname)
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

cat > /etc/motd <<EOF
==== Welcome to your Dev VM ====
City: ${CITY}
Weather today: ${WEATHER}
Hostname: ${HOSTNAME}
Time: ${TIMESTAMP}
Uptime: ${UPTIME}
Disk Usage: ${DISK_USAGE}
================================
EOF

log_message "[INFO] MOTD updated successfully."