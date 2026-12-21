#!/usr/bin/env bash
# Sends a signed sample session.completed delivery to the local receiver.
# Use the same secret as the receiver (AGILEBRAIN_WEBHOOK_SECRET).
set -euo pipefail
SECRET="${AGILEBRAIN_WEBHOOK_SECRET:-whsec_REPLACE-WITH-SIGNING-SECRET}"
BODY='{"event":"session.completed","sentAt":"2026-01-15T14:30:00.000Z","session":{"customId":"3f6c1e2a-9b7d-4c1e-8a52-0d4f7b9e6a10","status":"COMPLETED","deploymentId":"REPLACE-WITH-DEPLOYMENT-ID","needScores":{"exampleScore":0.61}}}'
T=$(date +%s)
SIG=$(printf '%s.%s' "$T" "$BODY" | openssl dgst -sha256 -hmac "$SECRET" | sed 's/^.* //')
curl -sS -o /dev/null -w 'HTTP %{http_code}\n' -X POST http://localhost:3000/agilebrain/REPLACE-WITH-RANDOM-PATH \
  -H "Content-Type: application/json" \
  -H "X-AgileBrain-Signature: t=$T,v1=$SIG" \
  --data-raw "$BODY"
