// Get DataLab keyword insight with the ScrapeBadger Naver Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/shopping-insight.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/naver/shopping-insight

const params = new URLSearchParams({
  category_id: '50000000',
  start_date: '2026-11-01',
  end_date: '2026-11-30',
  count: '10',
});

const response = await fetch(`https://scrapebadger.com/v1/naver/shopping/insight?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
