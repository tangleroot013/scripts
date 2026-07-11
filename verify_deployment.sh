#!/usr/bin/env bash
set -euo pipefail

TARGET_PORT=8888
HEALTH_URL="http://127.0.0.1:${TARGET_PORT}/health"

echo "🔍 Starting operational gatekeeper check..."

if systemctl is-active --quiet god-stack; then
    echo "✅ Process state: Active and running."
else
    echo "⚠️ Warning: god-stack service is down or staging execution handles manually."
fi

if ss -tln | grep -q ":${TARGET_PORT} "; then
    echo "✅ Socket state: Port ${TARGET_PORT} actively intercepting ingress traffic."
else
    echo "❌ Critical: No execution bounds found on port ${TARGET_PORT}." >&2
    exit 1
fi

echo "📡 Probing telemetry loop..."
if command -v curl &>/dev/null; then
    RESPONSE=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 "${HEALTH_URL}" || echo "000")
    if [[ "${RESPONSE}" -eq 200 ]]; then
        echo "✅ API State: Health check returns HTTP code 200."
    else
         echo "⚠️ API Health API failed or hasn't started yet (HTTP status: ${RESPONSE})"
    fi
else
    echo "⚠️ Skipped API check: 'curl' binary missing from execution layer."
fi
