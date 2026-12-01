"""Get Naver Shopping bestsellers with the ScrapeBadger Naver Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/shopping-bestsellers.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/naver/shopping-bestsellers
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/naver/shopping/bestsellers",
    headers={"X-API-Key": API_KEY},
    params={
        "category_id": "ALL",
        "period_type": "DAILY",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
