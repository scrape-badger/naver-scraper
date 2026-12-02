#!/usr/bin/env bash
# Search Naver with the ScrapeBadger Naver Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/naver/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/naver/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=아이폰 17 프로'
