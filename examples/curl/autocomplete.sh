#!/usr/bin/env bash
# Get search suggestions with the ScrapeBadger Naver Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/autocomplete.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/naver/autocomplete

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/naver/autocomplete" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=아이폰'
