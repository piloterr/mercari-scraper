<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=mercari-scraper"><img src="images/banner.png" alt="Mercari Scraper API by Piloterr – scrape Mercari data as JSON" width="100%"></a>
</p>

# Mercari Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=mercari-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Mercari Scraper API** lets you extract public data from Mercari as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Mercari Item API** — Get one Mercari listing from Japan, the US, Hong Kong or Taiwan: title, price, currency, photos and storefront.
- **Mercari Search API** — Search Mercari listings in Hong Kong, Taiwan and the US Japan shop: titles, prices, photos, sale status and the next page link.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Mercari Item API](#mercari-item-api) | `/v2/mercari/item` | 100 | Get one Mercari listing from Japan, the US, Hong Kong or Taiwan |
| [Mercari Search API](#mercari-search-api) | `/v2/mercari/search` | 200 | Search Mercari listings in Hong Kong, Taiwan and the US Japan shop |

## Table of contents

- [How it works](#how-it-works)
- [Mercari Item API](#mercari-item-api)
- [Mercari Search API](#mercari-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=mercari-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Mercari Item API

Get one Mercari listing from Japan, the US, Hong Kong or Taiwan: title, price, currency, photos and storefront.

`GET | POST https://api.piloterr.com/v2/mercari/item` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A Mercari item URL, or an item id together with region. |
| `region` | string | — | Storefront used when query is only an id: jp (default), us, hk, tw or us_jp. A URL already selects the region. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/mercari/item",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://jp.mercari.com/item/m34774590155",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type MercariItem = {
  id?: string;
  url?: string;
  brand?: string;
  image?: string;
  likes?: number;
  price?: number;
  title?: string;
  images?: string[];
  region?: string;
  seller?: {
    id?: string;
    url?: string;
    name?: string;
    sales?: number;
    rating?: number;
    username?: string;
    review_count?: number;
  };
  status?: string;
  category?: string;
  currency?: string;
  condition?: string;
  ships_from?: string;
  description?: string;
  price_display?: string;
  shipping_payer?: string;
  compare_at_price?: number;
};

const params = new URLSearchParams({
  "query": "https://jp.mercari.com/item/m34774590155",
});

const response = await fetch(`https://api.piloterr.com/v2/mercari/item?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as MercariItem;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/mercari/item
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://jp.mercari.com/item/m34774590155"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "m65958174501",
  "url": "https://www.mercari.com/us/item/m65958174501",
  "brand": "Nike",
  "image": "https://u-mercari-images.mercdn.net/photos/m65958174501_1.jpg?1784648734",
  "likes": 2,
  "price": 117,
  "title": "Nike Vaporfly 4",
  "images": [
    "https://u-mercari-images.mercdn.net/photos/m65958174501_1.jpg?1784648734",
    "https://u-mercari-images.mercdn.net/photos/m65958174501_2.jpg?1784648734"
  ],
  "region": "us",
  "seller": {
    "id": "example",
    "url": "example",
    "name": "example",
    "sales": 0,
    "rating": 0,
    "username": "example",
    "review_count": 0
  },
  "status": "on_sale",
  "category": "Athletic Shoes for Men",
  "currency": "USD",
  "condition": "New",
  "ships_from": "New York",
  "description": "**New and Never Worn** Pure speed and lightweight performance are what powers the Nike Vaporfly 4 with a ride carried by a full length ca…",
  "price_display": "$117.00",
  "shipping_payer": "Seller",
  "compare_at_price": 190
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Item id. |
| `url` | string | Listing URL on its storefront. |
| `brand` | string | Brand (US marketplace). |
| `image` | string | First photo URL. |
| `likes` | integer | Number of likes (US marketplace). |
| `price` | integer | Price in major currency units. |
| `title` | string | Listing title. |
| `images` | string[] | Photo URLs. |
| `region` | string | Storefront code: jp, us, hk, tw or us_jp. |
| `seller` | object | Seller id, username, rating, review_count, sales and profile url (US marketplace). |
| `seller.id` | string |  |
| `seller.url` | string |  |
| `seller.name` | string |  |
| `seller.sales` | integer |  |
| `seller.rating` | integer |  |
| `seller.username` | string |  |
| `seller.review_count` | integer |  |
| `status` | string | Listing status (US marketplace). |
| `category` | string | Category, when the listing carries one. |
| `currency` | string | ISO currency code. |
| `condition` | string | Item condition (US marketplace). |
| `ships_from` | string | Shipping origin (US marketplace). |
| `description` | string | Seller description (US marketplace). |
| `price_display` | string | Price with its currency symbol. |
| `shipping_payer` | string | Who pays shipping (US marketplace). |

## Mercari Search API

Search Mercari listings in Hong Kong, Taiwan and the US Japan shop: titles, prices, photos, sale status and the next page link.

`GET | POST https://api.piloterr.com/v2/mercari/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A keyword or a Mercari search URL. A URL selects the storefront. |
| `region` | string | — | Storefront for a keyword: hk, tw or us_jp. Set it with every keyword. A URL already selects the storefront. |
| `page` | string | — | pageToken value from pagination.next. Leave empty for the first page. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/mercari/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "nintendo switch",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type MercariSearch = {
  results?: {
    id?: string;
    url?: string;
    image?: string;
    price?: number;
    title?: string;
    region?: string;
    status?: string;
    currency?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: unknown;
  };
};

const params = new URLSearchParams({
  "query": "nintendo switch",
});

const response = await fetch(`https://api.piloterr.com/v2/mercari/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as MercariSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/mercari/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "nintendo switch"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "5b429880-d691-4619-8646-03153a20fcdd",
      "url": "https://hk.mercari.com/en/items/5b429880-d691-4619-8646-03153a20fcdd",
      "image": "https://static.mercdn.net/thumb/item/webp/m75777829386_1.jpg",
      "price": 219.61,
      "title": "Nintendo Switch The Game of Life",
      "region": "hk",
      "status": "on_sale",
      "currency": "HKD",
      "price_display": "HK$219.61"
    },
    {
      "id": "a0999f4c-4b94-4359-85f7-405388e57758",
      "url": "https://hk.mercari.com/en/items/a0999f4c-4b94-4359-85f7-405388e57758",
      "image": "https://static.mercdn.net/thumb/item/webp/m56825292275_1.jpg",
      "price": 219.61,
      "title": "Nintendo Switch Pokémon Violet",
      "region": "hk",
      "status": "on_sale",
      "currency": "HKD",
      "price_display": "HK$219.61"
    }
  ],
  "pagination": {
    "next": "https://hk.mercari.com/en/search?keyword=nintendo+switch&pageToken=F%2F%2BBBAEBBkN1cnNvcgH%2FggABDAH%2FgAAAE38DAQL%2FgAABAQEDVmFsARAAAAAY…",
    "page": 1,
    "per_page": 60,
    "total_pages": null,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Listings: id, url, title, price, price_display, currency, image, status, region |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].image` | string |  |
| `results[].price` | number |  |
| `results[].title` | string |  |
| `results[].region` | string |  |
| `results[].status` | string |  |
| `results[].currency` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page, per_page, total_results, total_pages and next page URL |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | null |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Item | Search |
|---|---|---|
| cURL (Bash) | [`item`](examples/curl/item.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`item`](examples/php/item.php) | [`search`](examples/php/search.php) |
| C# | [`item`](examples/csharp/Item.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`item`](examples/go/item.go) | [`search`](examples/go/search.go) |
| Java | [`item`](examples/java/ItemExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`item`](examples/ruby/item.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`item`](examples/nodejs/item.mjs) | [`search`](examples/nodejs/search.mjs) |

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
- **One API key, hundreds of sources** — Mercari plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=mercari-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Mercari?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/mercari/item` **100**, `/v2/mercari/search` **200**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=mercari-scraper) for plans.

### What data does the Mercari API return?

Each endpoint returns structured JSON: **Mercari Item** — `id`, `url`, `brand`, `image`, `likes`, `price`; **Mercari Search** — `results[]`, `results[].id`, `results[].url`, `results[].image`, `results[].price`, `results[].title`.

### How do I paginate Mercari results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Can I target a specific country or language?

Yes, use `region` — see the parameter tables above for accepted values.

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
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=mercari-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=mercari-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=mercari-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=mercari-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Mercari is a trademark of its respective owner. This repository is not affiliated with or endorsed by Mercari. Examples are released under the MIT license.</sub>
