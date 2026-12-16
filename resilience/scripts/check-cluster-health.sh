#!/usr/bin/env bash

set -uo pipefail

FAILURES=0

section() {
    printf '\n===== %s =====\n' "$1"
}

check() {
    local description="$1"
    shift

    echo "--- $description ---"

    if "$@"; then
        echo "PASS: $description"
    else
        echo "FAIL: $description"
        FAILURES=$((FAILURES + 1))
    fi
}

check_http() {
    local url="$1"
    local expected="$2"
    local code

    code=$(curl --connect-timeout 5 --max-time 15 \
        -sS -o /dev/null -w '%{http_code}' "$url") || return 1

    echo "HTTP $code"
    [[ "$code" == "$expected" ]]
}

check_nodes() {
    local nodes

    nodes=$(sudo docker node ls \
        --format '{{.Hostname}} {{.Status}} {{.Availability}} {{.ManagerStatus}}') \
        || return 1

    printf '%s\n' "$nodes"

    printf '%s\n' "$nodes" | awk '
        $2 == "Ready" { ready++ }
        $1 == "manager1" && $3 == "Drain" { m1++ }
        $1 == "manager2" && $3 == "Drain" { m2++ }
        $1 == "worker1" && $3 == "Active" { w1++ }
        $1 == "worker2" && $3 == "Active" { w2++ }
        $4 == "Leader" { leader++ }
        $4 == "Reachable" { reachable++ }
        END {
            exit !(NR == 4 && ready == 4 &&
                   m1 == 1 && m2 == 1 &&
                   w1 == 1 && w2 == 1 &&
                   leader == 1 && reachable == 1)
        }'
}

check_registry() {
    local code

    code=$(sudo curl \
        --cacert /etc/docker/certs.d/100.99.192.23/ca.crt \
        --connect-timeout 5 --max-time 15 \
        -sS -o /dev/null -w '%{http_code}' \
        https://100.99.192.23/v2/) || return 1

    echo "Harbor Registry: HTTP $code"
    [[ "$code" == "401" || "$code" == "200" ]]
}

section "SYSTEM INFORMATION"

date -Iseconds
hostname
free -h
df -h /

section "SYSTEM SERVICES"

check "Docker active" systemctl is-active docker
check "Tailscale active" systemctl is-active tailscaled

section "SWARM CLUSTER"

check "Swarm nodes and managers" check_nodes
check "Swarm service listing" sudo docker service ls

section "OVERLAY NETWORK"

check "BDIA network exists" sudo docker network inspect \
    bdia-network \
    --format 'Driver={{.Driver}} Scope={{.Scope}} Attachable={{.Attachable}}'

section "HARBOR"

check "Harbor HTTPS endpoint" check_registry

check "Nginx test service" check_http \
    http://100.99.192.23:8085 200

check "Apache test service" check_http \
    http://100.99.192.23:8086 200

section "MONITORING"

check "Prometheus health" check_http \
    http://100.114.242.8:9090/-/healthy 200

check "Prometheus readiness" check_http \
    http://100.114.242.8:9090/-/ready 200

section "SUMMARY"

echo "Failed checks: $FAILURES"

if (( FAILURES > 0 )); then
    echo "RESULT: FAIL"
    exit 1
fi

echo "RESULT: PASS"
