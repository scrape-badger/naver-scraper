"""Search Naver Place with the ScrapeBadger Naver Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/local.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/naver/local
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/naver/local",
    headers={"X-API-Key": API_KEY},
    params={
        "query": "성남 카페",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
