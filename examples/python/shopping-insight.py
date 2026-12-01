"""Get DataLab keyword insight with the ScrapeBadger Naver Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/shopping-insight.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/naver/shopping-insight
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/naver/shopping/insight",
    headers={"X-API-Key": API_KEY},
    params={
        "category_id": "50000000",
        "start_date": "2026-11-01",
        "end_date": "2026-11-30",
        "count": 10,
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
