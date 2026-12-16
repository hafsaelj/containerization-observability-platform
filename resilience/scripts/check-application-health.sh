#!/usr/bin/env bash

set -uo pipefail

BASE_URL="${1:-http://127.0.0.1:8081}"
BASE_URL="${BASE_URL%/}"
FAILURES=0

check_endpoint() {
    local name="$1"
    local path="$2"
    local result

    echo "===== $name ====="

    if result=$(curl \
        --connect-timeout 5 \
        --max-time 15 \
        -sS -o /dev/null \
        -w '%{http_code} %{time_total}' \
        "$BASE_URL$path"); then

        read -r code duration <<< "$result"

        echo "HTTP status: $code"
        echo "Response time: ${duration}s"

        if [[ "$code" == "200" ]]; then
            echo "PASS: $name"
            return 0
        fi
    fi

    echo "FAIL: $name"
    FAILURES=$((FAILURES + 1))
}

echo "===== APPLICATION HEALTH CHECK ====="

date -Iseconds
echo "Target: $BASE_URL"

check_endpoint "Frontend" "/"
check_endpoint "Properties API" "/api/properties"

echo "===== SUMMARY ====="
echo "Failed checks: $FAILURES"

if (( FAILURES > 0 )); then
    echo "RESULT: FAIL"
    exit 1
fi

echo "RESULT: PASS"
