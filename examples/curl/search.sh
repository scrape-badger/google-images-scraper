#!/usr/bin/env bash
# Search images with the ScrapeBadger Google Images Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search.sh
# Docs: https://docs.scrapebadger.com/api-reference/google/google-images/search-google-images

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/google/images/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'q=golden gate bridge'
