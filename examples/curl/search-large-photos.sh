#!/usr/bin/env bash
# Search large photos only with the ScrapeBadger Google Images Scraper API.
# The same endpoint with the size and type filters.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search-large-photos.sh
# Docs: https://docs.scrapebadger.com/api-reference/google/google-images/search-google-images

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/google/images/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'q=eiffel tower' \
  --data-urlencode 'imgsz=l' \
  --data-urlencode 'imgtype=photo'
