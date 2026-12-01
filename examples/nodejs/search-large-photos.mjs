// Search large photos only with the ScrapeBadger Google Images Scraper API.
//
// The same endpoint with the size and type filters.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/search-large-photos.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/google/google-images/search-google-images

const params = new URLSearchParams({
  q: 'eiffel tower',
  imgsz: 'l',
  imgtype: 'photo',
});

const response = await fetch(`https://scrapebadger.com/v1/google/images/search?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
