#!/usr/bin/env bash
# Search Naver News with the ScrapeBadger Naver Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/news.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/naver/news

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/naver/news" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=삼성전자'
