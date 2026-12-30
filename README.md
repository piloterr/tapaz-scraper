<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=tapaz-scraper"><img src="images/banner.png" alt="Tap.az Scraper API by Piloterr – scrape Tap.az data as JSON" width="100%"></a>
</p>

# Tap.az Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=tapaz-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Tap.az Scraper API** lets you extract public data from Tap.az as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Tap.az Ad API** — Get one Tap.az classified ad from its URL: price, city, description, photos, attributes, categories and seller type, as JSON for price tracking.
- **Tap.az Search API** — List Tap.az classified ads from a category URL or a keyword, with title, price, city, update date and photo, to watch the Azerbaijani market.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Tap.az Ad API](#tapaz-ad-api) | `/v2/tapaz/ad` | 100 | Get one Tap.az classified ad from its URL |
| [Tap.az Search API](#tapaz-search-api) | `/v2/tapaz/search` | 100 | List Tap.az classified ads from a category URL or a keyword, with title, price, city, update date and photo, to watch the Azerbaijani market. |

## Table of contents

- [How it works](#how-it-works)
- [Tap.az Ad API](#tapaz-ad-api)
- [Tap.az Search API](#tapaz-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=tapaz-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Tap.az Ad API

Get one Tap.az classified ad from its URL: price, city, description, photos, attributes, categories and seller type, as JSON for price tracking.

`GET | POST https://api.piloterr.com/v2/tapaz/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of one Tap.az ad, ending in its numeric id. A category URL is rejected. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/tapaz/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://tap.az/elanlar/dasinmaz-emlak/menziller/49511802",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type TapAzAd = {
  id?: string;
  url?: string;
  name?: string;
  image?: string;
  price?: number;
  views?: number;
  images?: string[];
  category?: string;
  location?: string;
  attributes?: {
    name?: string;
    value?: string;
  }[];
  categories?: string[];
  updated_at?: string;
  description?: string;
  seller_name?: string;
  seller_type?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://tap.az/elanlar/dasinmaz-emlak/menziller/49511802",
});

const response = await fetch(`https://api.piloterr.com/v2/tapaz/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as TapAzAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/tapaz/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://tap.az/elanlar/dasinmaz-emlak/menziller/49511802"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "49511802",
  "url": "https://tap.az/elanlar/dasinmaz-emlak/menziller/49511802",
  "name": "3-otaqlı yeni tikili, Yasamal r., 140 m²",
  "image": "https://tap.azstatic.com/uploads/full/2026%2F12%2F18%2F16%2F48%2F42%2F3064de9a-8b2e-4e6d-a57e-720c9f542bec%2F60290_oHyQQX8mx1u4ZQiHpbEAcA…",
  "price": 435000,
  "views": 20,
  "images": [
    "https://tap.azstatic.com/uploads/full/2026%2F12%2F18%2F16%2F48%2F42%2F3064de9a-8b2e-4e6d-a57e-720c9f542bec%2F60290_oHyQQX8mx1u4ZQiHpbEAcA…"
  ],
  "category": "Mənzillər",
  "location": "Bakı",
  "attributes": [
    {
      "name": "Elan növü",
      "value": "Satılır"
    },
    {
      "name": "Binanın tipi",
      "value": "Yeni tikili"
    }
  ],
  "categories": [
    "Daşınmaz əmlak",
    "Mənzillər"
  ],
  "updated_at": "2026-12-18",
  "description": "TƏCİLİ SATILIR! YASAMAL, 6-CI PARALLEL – KƏPƏZ MTK-NIN VİP BLOKUNDA MƏNZİL!",
  "seller_name": "example",
  "seller_type": "shop",
  "price_display": "435 000 ₼"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Numeric id of the ad. |
| `url` | string | URL of the ad. |
| `name` | string | Title of the ad. |
| `image` | string | URL of the first photo. |
| `price` | integer | Price in Azerbaijani manat, or null. |
| `views` | integer | View count shown by Tap.az, or null. |
| `images` | string[] | URLs of the photos. |
| `category` | string | Most specific category of the ad. |
| `location` | string | City or region of the ad. |
| `attributes[]` | object[] | Characteristics of the item, each with a name and a value. |
| `attributes[].name` | string |  |
| `attributes[].value` | string |  |
| `categories` | string[] | Category path, from the broadest to the most specific. |
| `updated_at` | string | Date of the last update, YYYY-MM-DD. |
| `description` | string | Text written by the seller, with its line breaks. |
| `seller_name` | string | Shop name, or the contact name for a private seller. |
| `seller_type` | string | shop or private. |
| `price_display` | string | Price with the manat sign, or null. |

## Tap.az Search API

List Tap.az classified ads from a category URL or a keyword, with title, price, city, update date and photo, to watch the Azerbaijani market.

`GET | POST https://api.piloterr.com/v2/tapaz/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A Tap.az category URL, or a keyword, up to 500 characters. A category URL gives targeted results and accepts a page number. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/tapaz/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://tap.az/elanlar/dasinmaz-emlak/menziller",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type TapAzSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    image?: string;
    price?: number;
    location?: string;
    updated_at?: string;
    price_display?: string;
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
  "query": "https://tap.az/elanlar/dasinmaz-emlak/menziller",
});

const response = await fetch(`https://api.piloterr.com/v2/tapaz/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as TapAzSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/tapaz/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://tap.az/elanlar/dasinmaz-emlak/menziller"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "49511796",
      "url": "https://tap.az/elanlar/dasinmaz-emlak/menziller/49511796",
      "name": "2-otaqlı yeni tikili kirayə verilir, Xırdalan ş., 47 m²",
      "image": "https://tap.azstatic.com/uploads/f460x345/2026%2F12%2F18%2F16%2F55%2F21%2F369aa2b1-c8a5-402e-a600-dad92cb0b0bd%2F60675_FxQUvqvCOhaYlpdKUB…",
      "price": 400,
      "location": "Xırdalan",
      "updated_at": "2026-12-18",
      "price_display": "400 ₼"
    }
  ],
  "pagination": {
    "next": "https://tap.az/elanlar/dasinmaz-emlak/menziller?page=2",
    "page": 1,
    "per_page": 24,
    "total_pages": 856,
    "total_results": 20542
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Ads of the page, each with id, name, url, price, price_display, location, updated_at and image. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].location` | string |  |
| `results[].updated_at` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page, per_page, total_results, total_pages and next, the URL of the following page or null. Totals can be null. |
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
- **One API key, hundreds of sources** — Tap.az plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=tapaz-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Tap.az?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/tapaz/ad` **100**, `/v2/tapaz/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=tapaz-scraper) for plans.

### What data does the Tap.az API return?

Each endpoint returns structured JSON: **Tap.az Ad** — `id`, `url`, `name`, `image`, `price`, `views`; **Tap.az Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].image`, `results[].price`.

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
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=tapaz-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=tapaz-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=tapaz-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=tapaz-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Tap.az is a trademark of its respective owner. This repository is not affiliated with or endorsed by Tap.az. Examples are released under the MIT license.</sub>
