// Search Naver News with the ScrapeBadger Naver Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/news.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/naver/news

const params = new URLSearchParams({
  query: '삼성전자',
});

const response = await fetch(`https://scrapebadger.com/v1/naver/news?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
