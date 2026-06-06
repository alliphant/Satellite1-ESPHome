#!/usr/bin/env bash
# Serve the Satellite1 "Hey Kate" web flasher locally and open it in Chrome.
# Web Serial requires a secure context; http://localhost qualifies, so no HTTPS
# is needed for local USB flashing.
set -euo pipefail
cd "$(dirname "$0")"
PORT="${PORT:-8765}"
URL="http://localhost:${PORT}/"

if [ ! -s firmware/satellite1-hey-kate.factory.bin ]; then
  echo "⚠️  firmware/satellite1-hey-kate.factory.bin is missing/empty."
  echo "    The page will load but 'Install' will fail until the compiled"
  echo "    ESPHome factory image is dropped in. Serving anyway..."
  echo
fi

echo "Serving web flasher → ${URL}"
echo "Use Google Chrome or Edge. Ctrl-C to stop."

# Open Chrome specifically (falls back to default browser).
( sleep 1; open -a "Google Chrome" "${URL}" 2>/dev/null || open "${URL}" 2>/dev/null || true ) &

exec python3 -m http.server "${PORT}"
