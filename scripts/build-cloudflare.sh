#!/usr/bin/env bash
# Cloudflare Workers Builds entry point. The build itself lives in build.sh,
# shared with Vercel.
set -euo pipefail

exec bash "$(dirname "$0")/build.sh"
