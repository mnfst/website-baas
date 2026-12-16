#!/usr/bin/env bash
# Builds the website and the Docusaurus docs, then nests the docs under /docs
# in the website output. Used by Vercel (vercel.json) and Cloudflare
# (build-cloudflare.sh).
set -euo pipefail

cd "$(dirname "$0")/.."

OUT=client/dist/website/browser

npx turbo build --filter=website --filter=docs
rm -rf "$OUT/docs"
cp -r docs/build "$OUT/docs"
