#!/usr/bin/env bash
# Get DataLab keyword insight with the ScrapeBadger Naver Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/shopping-insight.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/naver/shopping-insight

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/naver/shopping/insight" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'category_id=50000000' \
  --data-urlencode 'start_date=2026-11-01' \
  --data-urlencode 'end_date=2026-11-30' \
  --data-urlencode 'count=10'
