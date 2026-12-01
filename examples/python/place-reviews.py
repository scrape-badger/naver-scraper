"""Get place reviews with the ScrapeBadger Naver Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/place-reviews.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/naver/place-reviews
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

place_id = "1095485680"

response = requests.get(
    f"https://scrapebadger.com/v1/naver/place/{place_id}/reviews",
    headers={"X-API-Key": API_KEY},
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
