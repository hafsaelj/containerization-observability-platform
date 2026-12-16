#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")/.."

BASE_URL="${BASE_URL:-http://127.0.0.1:8081}"

TOKEN=$(python3 - "$BASE_URL" <<'PY'
import json
import sys
import urllib.request
from pathlib import Path

env = dict(
    line.split("=", 1)
    for line in Path(".env.demo-bdia").read_text().splitlines()
    if "=" in line and not line.startswith("#")
)

payload = {
    "email": "seller.demo@example.invalid",
    "password": env["DEMO_PASSWORD"]
}

req = urllib.request.Request(
    sys.argv[1] + "/api/auth/login",
    data=json.dumps(payload).encode(),
    headers={"Content-Type": "application/json"}
)

with urllib.request.urlopen(req, timeout=20) as response:
    print(json.load(response)["token"])
PY
)

curl --fail-with-body --silent --show-error \
    -H "Authorization: Bearer $TOKEN" \
    -F "images=@tests/demo-images/demo-1.png" \
    -F "images=@tests/demo-images/demo-2.png" \
    -F "images=@tests/demo-images/demo-3.png" \
    "$BASE_URL/api/multiple" \
    -o tests/demo-upload-result.json

python3 - <<'PY'
import json
from pathlib import Path

result = json.loads(
    Path("tests/demo-upload-result.json").read_text()
)

assert len(result["urls"]) == 3

print("Three images uploaded successfully")

for url in result["urls"]:
    print(url)
PY
