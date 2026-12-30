<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=catawiki-scraper"><img src="images/banner.png" alt="Catawiki Scraper API by Piloterr – scrape Catawiki data as JSON" width="100%"></a>
</p>

# Catawiki Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=catawiki-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Catawiki Scraper API** lets you extract public data from Catawiki as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Catawiki Ad API** — Get one Catawiki auction lot by URL or id: current bid, expert estimate, seller, auction dates, description and images.
- **Catawiki Search API** — Search Catawiki auction lots by keyword or search URL: titles, links, photos, auction ids, start dates and pages.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Catawiki Ad API](#catawiki-ad-api) | `/v2/catawiki/ad` | 100 | Get one Catawiki auction lot by URL or id |
| [Catawiki Search API](#catawiki-search-api) | `/v2/catawiki/search` | 100 | Search Catawiki auction lots by keyword or search URL |

## Table of contents

- [How it works](#how-it-works)
- [Catawiki Ad API](#catawiki-ad-api)
- [Catawiki Search API](#catawiki-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=catawiki-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Catawiki Ad API

Get one Catawiki auction lot by URL or id: current bid, expert estimate, seller, auction dates, description and images.

`GET | POST https://api.piloterr.com/v2/catawiki/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A lot URL on catawiki.com, or the numeric lot id (at least 5 digits). |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/catawiki/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.catawiki.com/en/l/109220562-chair-wood-a-set-of-two-vintage-chairs",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type CatawikiAd = {
  id?: string;
  url?: string;
  image?: string;
  price?: number;
  title?: string;
  images?: string[];
  seller?: string;
  auction?: string;
  ends_at?: string;
  category?: string;
  currency?: string;
  location?: string;
  subtitle?: string;
  starts_at?: string;
  auction_id?: string;
  seller_url?: string;
  description?: string;
  estimate_max?: number;
  estimate_min?: number;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.catawiki.com/en/l/109220562-chair-wood-a-set-of-two-vintage-chairs",
});

const response = await fetch(`https://api.piloterr.com/v2/catawiki/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as CatawikiAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/catawiki/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.catawiki.com/en/l/109220562-chair-wood-a-set-of-two-vintage-chairs"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "109220562",
  "url": "https://www.catawiki.com/en/l/109220562-chair-wood-a-set-of-two-vintage-chairs",
  "image": "https://assets.catawiki.com/image/cw_normal/plain/assets/catawiki/assets/2026/9/6/a/5/4/a543725f-c541-426b-af4b-1579c3500c4a.jpg",
  "price": 66,
  "title": "Chair - Wood - A set of two vintage chairs",
  "images": [
    "https://assets.catawiki.com/image/cw_normal/plain/assets/catawiki/assets/2026/9/6/a/5/4/a543725f-c541-426b-af4b-1579c3500c4a.jpg",
    "https://assets.catawiki.com/image/cw_normal/plain/assets/catawiki/assets/2026/9/6/d/4/7/d479bcff-1a5b-4a43-8b92-956a961c802e.jpg"
  ],
  "seller": "example",
  "auction": "Vintage Furniture Auction",
  "ends_at": "2026-12-27T19:00:00Z",
  "category": "Vintage Furniture",
  "currency": "EUR",
  "location": "Germany",
  "subtitle": "Sweden - Mid-century modern - 1980-1990",
  "starts_at": "2026-12-18T15:00:00Z",
  "auction_id": "1274397",
  "seller_url": "https://www.catawiki.com/en/u/15709727-mid-age-retro",
  "description": "Vintage Mid-Century Modern Chairs – Set of 2 Beautiful pair of vintage mid-century modern chairs with a unique and elegant design. The wh…",
  "estimate_max": 400,
  "estimate_min": 300,
  "price_display": "EUR 66"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Lot id. |
| `url` | string | Canonical lot URL. |
| `image` | string | First image URL. |
| `price` | integer | Current or final bid. Not a bid amount on a lot with no bid yet. |
| `title` | string | Lot title. |
| `images` | string[] | All image URLs of the lot. |
| `seller` | string | Seller shop name or user name. |
| `auction` | string | Auction name. |
| `ends_at` | string | Bidding end time. |
| `category` | string | Category name. |
| `currency` | string | Currency code. |
| `location` | string | Seller country. |
| `subtitle` | string | Line under the title, such as origin, style and period. |
| `starts_at` | string | Bidding start time. |
| `auction_id` | string | Auction id. |
| `seller_url` | string | Seller profile URL. |
| `description` | string | Seller's description of the lot. |
| `estimate_max` | integer | High expert estimate. |
| `estimate_min` | integer | Low expert estimate. |
| `price_display` | string | Currency code and price. |

## Catawiki Search API

Search Catawiki auction lots by keyword or search URL: titles, links, photos, auction ids, start dates and pages.

`GET | POST https://api.piloterr.com/v2/catawiki/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A keyword, or a search URL on www.catawiki.com whose path ends in /s. |
| `page` | number | — | Page number, starting at 1. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/catawiki/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "vintage chair",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type CatawikiSearch = {
  results?: {
    id?: string;
    url?: string;
    image?: string;
    price?: unknown;
    title?: string;
    seller?: unknown;
    subtitle?: string;
    starts_at?: string;
    auction_id?: string;
    price_display?: unknown;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "vintage chair",
});

const response = await fetch(`https://api.piloterr.com/v2/catawiki/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as CatawikiSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/catawiki/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "vintage chair"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "109684737",
      "url": "https://www.catawiki.com/en/l/109684737-fritz-hansen-niels-gammelgaard-lars-mathiesen-chair-pelikan-steel-plastic-rubber-four-vintage-chairs",
      "image": "https://assets.catawiki.com/image/cw_thumb2/plain/assets/catawiki/assets/2026/12/23/0/d/5/0d5e178f-970d-459f-9eb3-204509ae22e6.jpg",
      "price": null,
      "title": "Fritz Hansen - Niels Gammelgaard, Lars Mathiesen - Chair - Pelikan - Steel, Plastic, Rubber - Four vintage chairs.",
      "seller": null,
      "subtitle": "Denmark - Modern - 1980-1990",
      "starts_at": "2026-12-24T12:00:00+00:00",
      "auction_id": "1274114",
      "price_display": null
    },
    {
      "id": "108443445",
      "url": "https://www.catawiki.com/en/l/108443445-chair-teak-vintage-soviet-khokhloma-hand-painted-wooden-children-s-chair",
      "image": "https://assets.catawiki.com/image/cw_thumb2/plain/assets/catawiki/assets/2026/11/9/1/d/7/1d724d0a-fea1-41d6-8c43-86115a2ede14.jpg",
      "price": null,
      "title": "Chair - Teak - Vintage Soviet Khokhloma Hand-Painted Wooden Children's Chair",
      "seller": null,
      "subtitle": "Russia - - 1950-1960",
      "starts_at": "2026-12-25T17:00:00+00:00",
      "auction_id": "1308401",
      "price_display": null
    }
  ],
  "pagination": {
    "next": "https://www.catawiki.com/en/s?q=vintage+chair&page=2",
    "page": 1,
    "per_page": 48,
    "total_pages": 5,
    "total_results": 229
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Lots of the page: id, title, url, subtitle, image, price, price_display, auction_id, seller, starts_at. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].image` | string |  |
| `results[].price` | null |  |
| `results[].title` | string |  |
| `results[].seller` | null |  |
| `results[].subtitle` | string |  |
| `results[].starts_at` | string |  |
| `results[].auction_id` | string |  |
| `results[].price_display` | null |  |
| `pagination` | object | page, per_page (lots on this page), total_results, total_pages and next (URL of the next page, or null). |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Catawiki plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=catawiki-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Catawiki?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/catawiki/ad` **100**, `/v2/catawiki/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=catawiki-scraper) for plans.

### What data does the Catawiki API return?

Each endpoint returns structured JSON: **Catawiki Ad** — `id`, `url`, `image`, `price`, `title`, `images`; **Catawiki Search** — `results[]`, `results[].id`, `results[].url`, `results[].image`, `results[].price`, `results[].title`.

### How do I paginate Catawiki results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=catawiki-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=catawiki-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=catawiki-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=catawiki-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Catawiki is a trademark of its respective owner. This repository is not affiliated with or endorsed by Catawiki. Examples are released under the MIT license.</sub>
