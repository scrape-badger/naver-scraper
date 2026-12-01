#!/usr/bin/env bash
# Get Naver Shopping bestsellers with the ScrapeBadger Naver Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/shopping-bestsellers.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/naver/shopping-bestsellers

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/naver/shopping/bestsellers" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'category_id=ALL' \
  --data-urlencode 'period_type=DAILY'
