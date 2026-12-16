import json
import urllib.request
import urllib.error
from pathlib import Path

BASE = "http://127.0.0.1:8081"

env = dict(
    line.split("=", 1)
    for line in Path(".env.demo-bdia").read_text().splitlines()
    if "=" in line and not line.startswith("#")
)

def request(path, payload=None, token=None):
    headers = {"Content-Type": "application/json"}

    if token:
        headers["Authorization"] = f"Bearer {token}"

    req = urllib.request.Request(
        BASE + path,
        data=json.dumps(payload).encode()
        if payload is not None else None,
        headers=headers
    )

    try:
        with urllib.request.urlopen(req, timeout=20) as res:
            return res.status, json.load(res)
    except urllib.error.HTTPError as err:
        return err.code, json.load(err)

def login(role):
    status, result = request("/api/auth/login", {
        "email": f"{role}.demo@example.invalid",
        "password": env["DEMO_PASSWORD"]
    })
    assert status == 200, f"Login failed: {role}"
    return result["token"]

seller_token = login("seller")
buyer_token = login("buyer")

images = json.loads(
    Path("tests/demo-upload-result.json").read_text()
)["urls"]

assert len(images) == 3

properties = [
    ("Modern Apartment", "Kenitra", "apartment", "sale", 850000),
    ("Family House", "Rabat", "house", "sale", 1800000),
    ("Luxury Villa", "Casablanca", "house", "sale", 3500000),
    ("City Apartment", "Tangier", "apartment", "rent", 6500),
    ("Garden House", "Marrakech", "house", "sale", 2200000),
    ("Cozy Studio", "Kenitra", "apartment", "rent", 3000),
    ("Modern Office", "Rabat", "commercial", "rent", 9000),
    ("Residential Land", "Agadir", "land", "sale", 700000),
    ("Sea View Apartment", "Tangier", "apartment", "sale", 1400000),
    ("Spacious House", "Fes", "house", "sale", 1200000)
]

def make_payload(item, index):
    title, city, kind, listing, price = item

    return {
        "title": f"BDIA Demo - {title}",
        "description": "Synthetic property for BDIA demonstration.",
        "property_type": kind,
        "listing_type": listing,
        "price": price,
        "address": f"{index} Demo Street",
        "city": city,
        "state": city,
        "zip_code": "00000",
        "country": "Morocco",
        "bedrooms": 3,
        "bathrooms": 2,
        "area": 1200,
        "has_garage": True,
        "has_pool": False,
        "has_garden": True,
        "images": images
    }

print("=== BUYER PERMISSION TEST ===")

status, result = request(
    "/api/properties",
    make_payload(properties[0], 0),
    buyer_token
)

print("HTTP:", status)
assert status == 403, "Buyer permission test failed"
print("PASS: Buyer cannot create properties")

print("\n=== CREATE DEMO PROPERTIES ===")

for index, item in enumerate(properties, 1):
    status, result = request(
        "/api/properties",
        make_payload(item, index),
        seller_token
    )

    print(index, item[0], "HTTP:", status)

    if status not in (200, 201):
        print("ERROR:", result)
        raise SystemExit("Stopped after first failure")

print("\n=== LIST PROPERTIES ===")

status, result = request("/api/properties")

print("HTTP:", status)

if isinstance(result, list):
    print("Total properties:", len(result))

print("Seed completed")
