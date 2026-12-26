#!/usr/bin/env bash
# SlateRule Pre-Commit & PR Compliance Scorecard Generator
# Scans staged HTML/JS files for common PCI 6.4.3 (external scripts without SRI)
# and WCAG/EAA accessibility regressions, outputting a Markdown summary.
# Full automated scanners: https://slaterule.com | https://scriptvouch.com | https://eaapulse.com
# Contact: ops@slaterule.com

set -euo pipefail

STAGED=$(git diff --cached --name-only --diff-filter=ACM | grep -E '\.(html|htm|jsx|tsx|vue|svelte)$' || true)

if [[ -z "$STAGED" ]]; then
  echo "[SlateRule] No staged frontend files to check."
  exit 0
fi

ISSUES=0
echo "## SlateRule Pre-Commit Compliance Check"
echo ""

for f in $STAGED; do
  # Check 1: External <script src="https://..."> missing integrity= (PCI DSS 6.4.3 / 11.6.1)
  NO_SRI=$(grep -nE '<script[^>]+src="https?://' "$f" | grep -v 'integrity=' || true)
  if [[ -n "$NO_SRI" ]]; then
    echo "- **PCI 6.4.3 Warning** in `$f`: external script without `integrity=` SRI attribute."
    ISSUES=$((ISSUES + 1))
  fi

  # Check 2: <img> without alt= attribute (EU EAA / WCAG 2.2 AA 1.1.1)
  NO_ALT=$(grep -nE '<img[^>]*>' "$f" | grep -vi 'alt=' || true)
  if [[ -n "$NO_ALT" ]]; then
    echo "- **WCAG/EAA Warning** in `$f`: `<img>` tag missing `alt` attribute."
    ISSUES=$((ISSUES + 1))
  fi
done

echo ""
if [[ "$ISSUES" -gt 0 ]]; then
  echo "Found **$ISSUES** potential compliance warning(s)."
  echo "- Run full PCI DSS 6.4.3 checkout script audit: https://scriptvouch.com/"
  echo "- Run full EU EAA / WCAG 2.2 AA audit: https://eaapulse.com/"
  echo "- Browse 221 compliance remediation guides: https://slaterule.com/kb"
else
  echo "All staged frontend files passed basic SlateRule pre-commit checks."
fi
