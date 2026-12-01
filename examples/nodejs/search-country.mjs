// Search images in another country and language with the ScrapeBadger Google Images Scraper API.
//
// The same endpoint as a searcher in Germany sees it.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/search-country.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/google/google-images/search-google-images

const params = new URLSearchParams({
  q: 'weihnachtsmarkt',
  gl: 'de',
  hl: 'de',
});

const response = await fetch(`https://scrapebadger.com/v1/google/images/search?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
