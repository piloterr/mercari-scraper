#!/usr/bin/env bash
# Mercari Item API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./item.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/mercari/item" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://jp.mercari.com/item/m34774590155
