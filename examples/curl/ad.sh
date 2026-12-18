#!/usr/bin/env bash
# Tap.az Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/tapaz/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://tap.az/elanlar/dasinmaz-emlak/menziller/49511802
