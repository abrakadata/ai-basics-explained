#!/usr/bin/env bash
# Build public/ from ai-concepts.html and deploy to Firebase Hosting.
# Deploys two sites (see firebase.json): agents-101 serves the guide,
# ai-basics-explained (the old URL) only 301-redirects to it.
# Usage: scripts/deploy.sh            (full deploy)
#        scripts/deploy.sh preview    (temporary preview channel URL)
set -euo pipefail
cd "$(dirname "$0")/.."
scripts/check.sh
rm -rf public && mkdir -p public
cp ai-concepts.html public/index.html
cp ai-concepts.html public/ai-concepts.html   # keep the GitHub Pages-style URL working too
rm -rf public-redirect && mkdir -p public-redirect   # empty root for the redirect-only site
if [ "${1:-}" = "preview" ]; then
  firebase hosting:channel:deploy preview --expires 7d --only agents-101
else
  firebase deploy --only hosting
fi
