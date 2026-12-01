#!/usr/bin/env bash
# Get place reviews with the ScrapeBadger Naver Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/place-reviews.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/naver/place-reviews

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/naver/place/1095485680/reviews" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
