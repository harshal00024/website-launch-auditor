
#!/usr/bin/env bash
set -euo pipefail

URL="${1:-}"

if [[ -z "$URL" ]]; then
  echo "Usage: $0 https://example.com"
  exit 2
fi

if [[ "$URL" != https://* ]]; then
  echo "FAIL: URL must use HTTPS"
  exit 1
fi

echo "Checking HTTPS: $URL"

RESULT=$(curl -sS -L -o /dev/null \
  --max-time 20 \
  -w '%{http_code} %{url_effective} %{ssl_verify_result}' \
  "$URL") || {
    echo "FAIL: Connection or TLS verification failed"
    exit 1
  }

read -r STATUS FINAL_URL TLS_RESULT <<< "$RESULT"

echo "HTTP status: $STATUS"
echo "Final URL: $FINAL_URL"
echo "TLS verification result: $TLS_RESULT"

if [[ "$STATUS" -ge 200 && "$STATUS" -lt 400 && "$TLS_RESULT" == "0" ]]; then
  echo "PASS: HTTPS verification successful"
else
  echo "FAIL: HTTPS verification failed"
  exit 1
fi
