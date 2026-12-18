<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Mercari Scraper API by Piloterr – scrape Mercari data as JSON" width="100%"></a>
</p>

# Mercari Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Mercari Scraper API** lets you extract public data from Mercari as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Mercari Item API** — Retrieve one Mercari listing, including title, price, currency, photos, and the storefront region.
- **Mercari Search API** — Search Mercari listings and return titles, prices, photos, and the next page token.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Mercari Item API](#mercari-item-api) | `/v2/mercari/item` | 100 | Retrieve one Mercari listing, including title, price, currency, photos, and the storefront region. |
| [Mercari Search API](#mercari-search-api) | `/v2/mercari/search` | 200 | Search Mercari listings and return titles, prices, photos, and the next page token. |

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

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Mercari Item API

Retrieve one Mercari listing, including title, price, currency, photos, and the storefront region.

`GET | POST https://api.piloterr.com/v2/mercari/item` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A Mercari item URL, or an item id together with region. |
| `region` | string | — | Storefront used when query is only an id. A URL already selects the region. |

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
  image?: string;
  price?: number;
  title?: string;
  images?: string[];
  region?: string;
  currency?: string;
  price_display?: string;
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
  "id": "m34774590155",
  "url": "https://jp.mercari.com/item/m34774590155",
  "image": "https://static.mercdn.net/item/detail/orig/photos/m34774590155_1.jpg?1794212505",
  "price": 2300,
  "title": "d’zzit ディジット フード付きスウェット パーカー ピンク ワッペン",
  "images": [
    "https://static.mercdn.net/item/detail/orig/photos/m34774590155_1.jpg?1794212505"
  ],
  "region": "jp",
  "currency": "JPY",
  "price_display": "¥2,300"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `image` | string |  |
| `price` | integer |  |
| `title` | string |  |
| `images` | string[] |  |
| `region` | string |  |
| `currency` | string |  |
| `price_display` | string |  |

## Mercari Search API

Search Mercari listings and return titles, prices, photos, and the next page token.

`GET | POST https://api.piloterr.com/v2/mercari/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A keyword or a Mercari search URL. The URL selects the storefront. |
| `region` | string | — | Storefront for a bare keyword. A URL already selects the region. |
| `page` | string | — | pageToken from pagination.next. Leave empty for the first page. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/mercari/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://japan.us.mercari.com/en/search?keyword=dz",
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
  "query": "https://japan.us.mercari.com/en/search?keyword=dz",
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

{"query": "https://japan.us.mercari.com/en/search?keyword=dz"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "bb850a33-2716-4e48-b67c-3d1d8e65fccc",
      "url": "https://japan.us.mercari.com/en/items/bb850a33-2716-4e48-b67c-3d1d8e65fccc",
      "image": "https://assets.mercari-shops-static.com/-/small/plain/2JPczJGKnJEzBS5zNFrePW.jpg@jpg",
      "price": 8.18,
      "title": "[Management Number 1] Cardfight!! Vanguard, single card, DZ series, booster pack DZ-BT14 \"Crimson Moon Messenger\" DZ/BT14/056R Blitz Desi…",
      "region": "us_jp",
      "status": "on_sale",
      "currency": "USD",
      "price_display": "$8.18"
    }
  ],
  "pagination": {
    "next": "https://japan.us.mercari.com/en/search?keyword=dz&pageToken=F%2F%2BBBAEBBkN1cnNvcgH%2FggABDAH%2FgAAAE38DAQL%2FgAABAQEDVmFsARAAAAAY%2F4IAA…",
    "page": 1,
    "per_page": 86,
    "total_pages": null,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].image` | string |  |
| `results[].price` | number |  |
| `results[].title` | string |  |
| `results[].region` | string |  |
| `results[].status` | string |  |
| `results[].currency` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object |  |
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
- **One API key, hundreds of sources** — Mercari plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Mercari?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/mercari/item` **100**, `/v2/mercari/search` **200**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Mercari API return?

Each endpoint returns structured JSON: **Mercari Item** — `id`, `url`, `image`, `price`, `title`, `images`; **Mercari Search** — `results[]`, `results[].id`, `results[].url`, `results[].image`, `results[].price`, `results[].title`.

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

- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Automobile.tn Scraper API](https://github.com/piloterr/automobiletn-scraper)
- [Autoplius Scraper API](https://github.com/piloterr/autoplius-scraper)
- [AutoScout24 Scraper API](https://github.com/piloterr/autoscout24-scraper)
- [Autotalli Scraper API](https://github.com/piloterr/autotalli-scraper)
- [Autotrader Scraper API](https://github.com/piloterr/autotrader-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Mercari is a trademark of its respective owner. This repository is not affiliated with or endorsed by Mercari. Examples are released under the MIT license.</sub>
