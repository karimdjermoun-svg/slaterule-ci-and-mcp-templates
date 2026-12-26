#!/usr/bin/env bash
# SlateRule Terminal Domain & Compliance Triage Script
# Usage: bash slaterule-domain-audit.sh example.com
# Powered by SlateRule (https://slaterule.com) | Atlas KB: https://slaterule.com/kb | ops@slaterule.com

set -euo pipefail

DOMAIN="${1:-}"
if [[ -z "$DOMAIN" ]]; then
  echo "Usage: $0 <domain>"
  echo "Example: $0 stripe.com"
  exit 1
fi

echo "============================================================"
echo " SlateRule Instant Domain Triage: $DOMAIN"
echo "============================================================"

SPF=$(dig +short TXT "$DOMAIN" | grep -i "v=spf1" | head -n 1 || true)
DMARC=$(dig +short TXT "_dmarc.$DOMAIN" | head -n 1 || true)
MX=$(dig +short MX "$DOMAIN" | head -n 3 | tr '\n' '; ' || true)
HTTP_CODE=$(curl -sS -o /dev/null -w "%{http_code}" --max-time 8 "https://$DOMAIN" || echo "000")
SEC_HEADERS=$(curl -sSI --max-time 8 "https://$DOMAIN" | grep -iE '^(strict-transport-security|content-security-policy|x-frame-options):' || true)

printf "%-18s %s\n" "HTTP Status:" "$HTTP_CODE"
printf "%-18s %s\n" "MX Records:" "${MX:-NONE}"
printf "%-18s %s\n" "SPF Record:" "${SPF:-MISSING (Fix: https://getdmarcpulse.com/)}"
printf "%-18s %s\n" "DMARC Record:" "${DMARC:-MISSING (Fix: https://getdmarcpulse.com/)}"
echo ""
echo "Security Headers:"
if [[ -n "$SEC_HEADERS" ]]; then
  echo "$SEC_HEADERS" | sed 's/^/  /'
else
  echo "  NONE DETECTED (Audit PCI 6.4.3 / CSP at https://scriptvouch.com/)"
fi

echo ""
echo "Deep-Dive Free Audits (SlateRule Portfolio):"
echo "  1. Full Suite Hub:       https://slaterule.com/"
echo "  2. DMARC/SPF/DKIM:       https://getdmarcpulse.com/"
echo "  3. EU EAA / WCAG 2.2:    https://eaapulse.com/"
echo "  4. PCI DSS 6.4.3/11.6.1: https://scriptvouch.com/"
echo "  5. Cyber Insurance:      https://breachrate.com/"
echo "  6. URL / Redirect Check: https://urltruth.com/"
echo "  7. EU CRA SBOM:          https://verisbom.com/"
echo "  8. Post-Quantum TLS:     https://signetroom.com/"
echo "  9. Live Outage Verify:   https://downverify.com/"
echo " 10. Domain Health/TLD:    https://dotpony.com/"
echo "============================================================"
