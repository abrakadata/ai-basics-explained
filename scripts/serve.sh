#!/usr/bin/env bash
# Serve the guide locally. Usage: scripts/serve.sh [port]
cd "$(dirname "$0")/.." && echo "Serving $(pwd) at http://localhost:${1:-8080}/ai-concepts.html" && exec python3 -m http.server "${1:-8080}"
