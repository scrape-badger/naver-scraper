"""Get trending shopping keywords with the ScrapeBadger Naver Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/shopping-keywords.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/naver/shopping-keywords
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/naver/shopping/keywords",
    headers={"X-API-Key": API_KEY},
    params={
        "category_id": "50000000",
        "period_type": "WEEKLY",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
