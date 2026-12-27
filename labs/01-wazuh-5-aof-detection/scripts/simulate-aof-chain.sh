#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:-http://127.0.0.1}"

echo "[1/3] Triggering web recon and source map harvesting..."
curl -A "security-scan" -s "${TARGET}/assets/app.js.map" > /dev/null

echo "[2/3] Triggering post-exploitation command injection under www-data..."
curl -s "${TARGET}/api/internal/ping?host=127.0.0.1;whoami;cat%20/var/www/html/.env" > /dev/null

echo "[3/3] Dropping timestamped PHP WebShell in /var/www/html..."
SHELL_NAME="shell_$(date +%s).php"
echo "<?php echo 'aof_test'; ?>" > "/tmp/${SHELL_NAME}"
curl -s -F "file=@/tmp/${SHELL_NAME}" "${TARGET}/api/internal/upload" > /dev/null
rm -f "/tmp/${SHELL_NAME}"

echo "Done. Check Wazuh Threat Hunting and Alerting > Alerts in 1-2 minutes."