#!/usr/bin/env bash
# Get trending shopping keywords with the ScrapeBadger Naver Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/shopping-keywords.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/naver/shopping-keywords

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/naver/shopping/keywords" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'category_id=50000000' \
  --data-urlencode 'period_type=WEEKLY'
