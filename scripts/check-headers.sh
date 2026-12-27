
#!/usr/bin/env bash
set -euo pipefail

URL="${1:-}"

if [[ -z "$URL" || "$URL" != https://* ]]; then
  echo "Usage: $0 https://example.com"
  exit 2
fi

HEADERS=$(mktemp)
trap 'rm -f "$HEADERS"' EXIT

echo "Checking security headers: $URL"

STATUS=$(curl -sS -L --max-time 20 \
  -D "$HEADERS" -o /dev/null \
  -w '%{http_code}' "$URL") || {
    echo "FAIL: Unable to connect"
    exit 1
  }

echo "HTTP status: $STATUS"

for HEADER in \
  strict-transport-security \
  content-security-policy \
  x-content-type-options \
  referrer-policy \
  permissions-policy
do
  if grep -qi "^${HEADER}:" "$HEADERS"; then
    echo "PRESENT: $HEADER"
  else
    echo "MISSING: $HEADER"
  fi
done

echo "Review missing headers against your application requirements."
