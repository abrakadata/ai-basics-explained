#!/usr/bin/env bash
# Build public/ from ai-concepts.html and deploy to Firebase Hosting.
# Usage: scripts/deploy.sh            (full deploy)
#        scripts/deploy.sh preview    (temporary preview channel URL)
set -euo pipefail
cd "$(dirname "$0")/.."
scripts/check.sh
rm -rf public && mkdir -p public
cp ai-concepts.html public/index.html
cp ai-concepts.html public/ai-concepts.html   # keep the GitHub Pages-style URL working too
if [ "${1:-}" = "preview" ]; then
  firebase hosting:channel:deploy preview --expires 7d
else
  firebase deploy --only hosting
fi
