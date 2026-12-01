#!/usr/bin/env bash
# Get place details with the ScrapeBadger Naver Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/place.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/naver/place

curl -sS --max-time 180 -G "https://scrapebadger.com/v1/naver/place/1095485680" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
