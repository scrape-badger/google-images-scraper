#!/usr/bin/env bash
# Search images in another country and language with the ScrapeBadger Google Images Scraper API.
# The same endpoint as a searcher in Germany sees it.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search-country.sh
# Docs: https://docs.scrapebadger.com/api-reference/google/google-images/search-google-images

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/google/images/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'q=weihnachtsmarkt' \
  --data-urlencode 'gl=de' \
  --data-urlencode 'hl=de'
