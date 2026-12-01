#!/usr/bin/env bash
# List shopping categories with the ScrapeBadger Naver Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/shopping-categories.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/naver/shopping-categories

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/naver/shopping/categories" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
