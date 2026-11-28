#!/usr/bin/env bash
# ==============================================================================
# start-mac.sh — Run Free Wi-Fi Captive Portal on Mac mini
# Usage: ./start-mac.sh
# ==============================================================================
set -e

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$DIR"

# Detect primary LAN IP (en0 Ethernet or en1 Wi-Fi)
LAN_IP="$(ipconfig getifaddr en0 2>/dev/null || ipconfig getifaddr en1 2>/dev/null || echo '127.0.0.1')"

export LOCAL_ONLY="true"
export HOST="0.0.0.0"
export ADMIN_PORT="${ADMIN_PORT:-3000}"
export USER_PORT="${USER_PORT:-3001}"
export PORTAL_IP="${PORTAL_IP:-$LAN_IP}"
export DRY_RUN="${DRY_RUN:-false}"

echo "================================================================"
echo "  🚀 Starting Free Wi-Fi Captive Portal on Mac mini"
echo "================================================================"
echo "  Mode:         Local Hosting (SQLite: wifi.db, Direct Email Auth)"
echo "  LAN IP:       $LAN_IP"
echo "  User Portal:  http://${LAN_IP}:${USER_PORT}/portal"
echo "  Admin Panel:  http://localhost:${ADMIN_PORT} (or http://${LAN_IP}:${ADMIN_PORT})"
echo "================================================================"
echo ""

# Run server with Node.js
exec /usr/local/bin/node server.js
