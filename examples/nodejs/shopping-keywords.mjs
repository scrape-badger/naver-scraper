// Get trending shopping keywords with the ScrapeBadger Naver Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/shopping-keywords.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/naver/shopping-keywords

const params = new URLSearchParams({
  category_id: '50000000',
  period_type: 'WEEKLY',
});

const response = await fetch(`https://scrapebadger.com/v1/naver/shopping/keywords?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
