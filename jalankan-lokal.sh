#!/usr/bin/env sh
# RStudio - server lokal di http://127.0.0.1:8770
cd "$(dirname "$0")" || exit 1
echo "RStudio: http://127.0.0.1:8770/  (Ctrl+C untuk berhenti)"
exec python3 -m http.server 8770 --bind 127.0.0.1
