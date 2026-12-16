import json
import urllib.request
import urllib.error
from pathlib import Path

BASE_URL = "http://127.0.0.1:8081/api/auth"

env = dict(
    line.split("=", 1)
    for line in Path(".env.demo-bdia").read_text().splitlines()
    if "=" in line and not line.startswith("#")
)

password = env["DEMO_PASSWORD"]

def post(endpoint, payload):
    request = urllib.request.Request(
        f"{BASE_URL}/{endpoint}",
        data=json.dumps(payload).encode(),
        headers={"Content-Type": "application/json"},
        method="POST"
    )

    try:
        with urllib.request.urlopen(request, timeout=15) as response:
            return response.status, json.load(response)
    except urllib.error.HTTPError as error:
        return error.code, json.load(error)

accounts = [
    {
        "email": "buyer.demo@example.invalid",
        "first_name": "Demo",
        "last_name": "Buyer",
        "user_type": "buyer"
    },
    {
        "email": "seller.demo@example.invalid",
        "first_name": "Demo",
        "last_name": "Seller",
        "user_type": "seller"
    },
    {
        "email": "agent.demo@example.invalid",
        "first_name": "Demo",
        "last_name": "Agent",
        "user_type": "agent",
        "agency_name": "BDIA Demo Agency",
        "license_id": "BDIA-DEMO-001"
    }
]

print("=== REGISTRATION TESTS ===")

for account in accounts:
    payload = {
        **account,
        "password": password,
        "phone": "0600000000"
    }

    status, result = post("register", payload)

    print(
        account["user_type"],
        "HTTP:", status,
        "PASS" if status == 201 else "FAIL"
    )

    if status != 201:
        print("Registration failed; inspect backend logs.")

print("\n=== LOGIN TESTS ===")

for account in accounts:
    status, result = post("login", {
        "email": account["email"],
        "password": password
    })

    token_exists = bool(result.get("token"))
    role = result.get("user", {}).get("user_type")

    passed = (
        status == 200
        and token_exists
        and role == account["user_type"]
    )

    print(
        account["user_type"],
        "HTTP:", status,
        "Token:", token_exists,
        "Role:", role,
        "PASS" if passed else "FAIL"
    )

print("\n=== INVALID PASSWORD TEST ===")

status, result = post("login", {
    "email": accounts[0]["email"],
    "password": password + "-incorrect"
})

print("HTTP:", status)
print("PASS" if status == 401 else "CHECK RESPONSE")
