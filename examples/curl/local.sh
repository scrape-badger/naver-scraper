#!/usr/bin/env bash
# Search Naver Place with the ScrapeBadger Naver Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/local.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/naver/local

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/naver/local" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=성남 카페'
