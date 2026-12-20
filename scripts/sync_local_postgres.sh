#!/usr/bin/env bash
set -euo pipefail

APP_URL="${VOUCHARD_URL:-http://localhost:3001}"
EMAIL="${VOUCHARD_DEV_EMAIL:-demo@vouchard.com}"
COOKIE_JAR="$(mktemp -t vouchard-cookies.XXXXXX)"
trap 'rm -f "$COOKIE_JAR"' EXIT

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

if [[ ! -f "$ROOT_DIR/target/manifest.json" ]]; then
  echo "target/manifest.json not found. Run 'dbt docs generate --profiles-dir .' first." >&2
  exit 1
fi

CSRF=$(curl -fsS -c "$COOKIE_JAR" "$APP_URL/api/auth/csrf" | python3 -c "import sys,json; print(json.load(sys.stdin)['csrfToken'])")

curl -fsS -b "$COOKIE_JAR" -c "$COOKIE_JAR" -X POST "$APP_URL/api/auth/callback/dev-login" \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "email=${EMAIL}&csrfToken=${CSRF}&json=true" > /dev/null

echo "Uploading target/manifest.json -> $APP_URL/api/ingest/manifest"
curl -fsS -b "$COOKIE_JAR" -X POST "$APP_URL/api/ingest/manifest" \
  -F "file=@${ROOT_DIR}/target/manifest.json"
echo ""

echo "Uploading YAML docs -> $APP_URL/api/ingest/schema-yml"
curl -fsS -b "$COOKIE_JAR" -X POST "$APP_URL/api/ingest/schema-yml" \
  -F "file1=@${ROOT_DIR}/models/staging/_staging.yml" \
  -F "file2=@${ROOT_DIR}/models/intermediate/_intermediate.yml" \
  -F "file3=@${ROOT_DIR}/models/marts/customer.yml" \
  -F "file4=@${ROOT_DIR}/models/marts/revenue.yml" \
  -F "file5=@${ROOT_DIR}/docs/metrics.yml"
echo ""
