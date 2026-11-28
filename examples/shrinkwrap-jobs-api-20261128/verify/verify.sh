#!/usr/bin/env bash
# Shrink Wrap example harness. Needs: bash, curl, jq.
# Reads SW_BASE_URL and SW_API_TOKEN from the environment. Exits non-zero on any failure.
set -uo pipefail
: "${SW_BASE_URL:?set SW_BASE_URL}"
: "${SW_API_TOKEN:?set SW_API_TOKEN}"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
FIX="$HERE/fixtures/job-create.json"
fail=0
check() { if [ "$2" = "$3" ]; then echo "PASS $1"; else echo "FAIL $1 (expected $3, got $2)"; fail=1; fi; }

# Unique key per run so C1 always creates.
KEY="sw-$(date +%s)"
BODY=$(jq --arg k "$KEY" '.idempotencyKey=$k' "$FIX")

resp=$(curl -s -w '\n%{http_code}' -X POST "$SW_BASE_URL/jobs" \
  -H "Authorization: Bearer $SW_API_TOKEN" -H 'Content-Type: application/json' -d "$BODY")
code=$(tail -n1 <<<"$resp"); json=$(sed '$d' <<<"$resp")
check C1-create-201 "$code" 201
check C2-has-id "$(jq -r 'has("id")' <<<"$json" 2>/dev/null)" true
check C3-status-queued "$(jq -r '.status' <<<"$json" 2>/dev/null)" queued
check C4-type-echoed "$(jq -r '.type' <<<"$json" 2>/dev/null)" render

code2=$(curl -s -o /dev/null -w '%{http_code}' -X POST "$SW_BASE_URL/jobs" \
  -H "Authorization: Bearer $SW_API_TOKEN" -H 'Content-Type: application/json' -d "$BODY")
check C5-duplicate-409 "$code2" 409

exit $fail
