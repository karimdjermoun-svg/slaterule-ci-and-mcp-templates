#!/usr/bin/env bash
set -euo pipefail
DOMAIN="${1:-}"
if [[ -z "$DOMAIN" ]]; then
  echo "Usage: slaterule-audit <domain>" >&2
  exit 1
fi
echo "==> Running SlateRule 10-Pillar Audit for: $DOMAIN"
curl -fsSL "https://slaterule.com/api/master-check?domain=${DOMAIN}" | jq .
echo "==> Certificate: https://slaterule.com/cert/${DOMAIN}"
echo "==> Live Badge:  https://slaterule.com/badge/${DOMAIN}.svg"
