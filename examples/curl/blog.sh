#!/usr/bin/env bash
# Search Naver blogs with the ScrapeBadger Naver Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/blog.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/naver/blog

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/naver/blog" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=서울 카페 추천'
