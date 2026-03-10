#!/usr/bin/env bash
set -euo pipefail

# 🌐 Turbo Domain + Cloudflare Diagnostic Suite (2026)
# Usage: ./verify-domain.sh <domain>

DOMAIN=${1:-"portfolio.turbo.sh"}
USERNAME="Turbo-the-tech-dev"

echo "🔍 Auditing Domain: $DOMAIN"
echo "------------------------------------------------"

echo "1. Checking A Records via Cloudflare (1.1.1.1)..."
IPS=$(dig +short "$DOMAIN" A @1.1.1.1)
echo "$IPS"

if [[ "$IPS" == *"104."* || "$IPS" == *"172."* ]]; then
    echo -e "⚠️  [CLOUD STATE] Cloudflare Proxy (Orange Cloud) detected."
    echo "   - Note: GitHub Pages validation may fail while proxied."
    echo "   - Action: Toggle to Gray Cloud if 'InvalidDNSError' persists."
else
    echo -e "✅ [CLOUD STATE] DNS-only (Gray Cloud) or Direct detected."
fi

echo -e "\n2. Checking CNAME (www/subdomain)..."
dig +short "www.$DOMAIN" CNAME @1.1.1.1

echo -e "\n3. Probing Headers (Server/HTTPS)..."
HEADER=$(curl -Is "https://$DOMAIN" | grep -E "HTTP/|Server:|Strict-Transport-Security")
if [ -z "$HEADER" ]; then
    echo "❌ HTTPS not active or unreachable."
else
    echo "$HEADER"
fi

echo "------------------------------------------------"
echo "✅ Audit Complete."
