#!/usr/bin/env bash
# Catawiki Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/catawiki/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.catawiki.com/en/l/109220562-chair-wood-a-set-of-two-vintage-chairs
