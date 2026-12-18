# VoxSheet API & MCP Examples

Working examples for the [VoxSheet](https://voxsheet.com) API: 64 deterministic
calculators, converters and text/data tools you can call from your own
app, script or AI agent. Full guide: https://voxsheet.com/guides/api ·
OpenAPI spec: https://voxsheet.com/api/v1/openapi

## Quick start

1. Create an API key in your VoxSheet dashboard (https://voxsheet.com). Keys start with
   `sbk_` and are shown once — store yours in an environment variable,
   never in code or in a public repository.
2. List the live catalogue (no key needed):

   ```bash
   curl https://voxsheet.com/api/v1/tools
   ```

3. Call a tool:

   ```bash
   curl -X POST https://voxsheet.com/api/v1/tools/loan_emi \
     -H "Authorization: Bearer $VOXSHEET_API_KEY" \
     -H "Content-Type: application/json" \
     -d '{"principal": 100000, "annual_rate_percent": 8, "months": 60}'
   ```

## Examples in this repo

| File | Shows |
| --- | --- |
| [`examples/curl.sh`](examples/curl.sh) | Catalogue, EMI, unit conversion, hashing, balance |
| [`examples/python.py`](examples/python.py) | Same calls with `urllib` (no dependencies) |
| [`examples/javascript.mjs`](examples/javascript.mjs) | Same calls with `fetch` (Node 18+) |
| [`examples/mcp-config.json`](examples/mcp-config.json) | MCP client config (Streamable HTTP) |

## MCP (for AI agents)

Point any MCP client at `https://voxsheet.com/mcp` (Streamable HTTP) with header
`Authorization: Bearer <your key>`. Narrow the tool list with
`?toolset=core`, `finance`, `dev` or `data` — see
[`examples/mcp-config.json`](examples/mcp-config.json).

## Limits and pricing

- Rate limit: 60 requests/minute per account; over that the API answers
  `429 rate_limited`.
- Each tool call is 1 credit when charging is on — **free during the
  launch offer**. Failed calls are never charged.
- Check your plan and balance any time: `GET https://voxsheet.com/api/v1/balance`.

## Tool catalogue (64 tools, live on 2026-12-17)

### `core` (13 tools)

| Tool | What it does |
| --- | --- |
| `add_days` | Add (or subtract) days to an ISO date. |
| `age_calculate` | Exact age in years, months and days from date of birth (optional as-on date). |
| `calculate` | Evaluate an arithmetic expression safely (+ - * / % ^ parentheses, sqrt/abs/log/ln/sin/cos/tan, pi, e). |
| `convert_file_size` | Convert file sizes (B, KB, MB, GB, TB, KiB, MiB...). |
| `convert_temperature` | Convert temperature between celsius, fahrenheit and kelvin. |
| `convert_timezone` | Convert a wall-clock time between IANA time zones. |
| `convert_units` | Convert between units in a category (length, weight, volume, area, speed, time, pressure, energy, power, data). |
| `date_diff` | Difference between two ISO dates in days, weeks, months and years. |
| `iso_to_timestamp` | Convert an ISO date-time to a Unix epoch. |
| `morse_code` | Encode text to Morse code or decode Morse to text (direction: encode|decode). |
| `percentage` | Percentage helpers: percent_of, what_percent, percent_change (provide mode + a + b). |
| `roman_numerals` | Convert between integers and Roman numerals (provide value or roman). |
| `timestamp_to_iso` | Convert a Unix epoch (seconds or ms) to an ISO 8601 date-time. |

### `data` (14 tools)

| Tool | What it does |
| --- | --- |
| `case_convert` | Convert text case: upper, lower, title, sentence, camel, pascal, snake, kebab, alternating, inverse. |
| `dedupe_lines` | Remove duplicate lines from text, keeping first occurrence order. |
| `extract_emails` | Extract unique email addresses from text. |
| `extract_numbers` | Extract numbers from text. |
| `extract_urls` | Extract unique URLs from text. |
| `keyword_density` | Keyword density percent of a phrase in text. |
| `linear_regression` | Least-squares linear regression y = slope*x + intercept with R-squared. |
| `readability` | Readability scores (Flesch, Flesch-Kincaid, Gunning Fog, SMOG, Coleman-Liau, ARI). |
| `slugify` | Make a URL slug from text. |
| `sort_lines` | Sort lines alphabetically (optional descending, case-sensitive, dedupe). |
| `statistics_summary` | Count, sum, mean, median, mode, min, max, range, variance and standard deviation of a number array. |
| `validate_email` | Validate email address format (syntax only, no mailbox check). |
| `validate_url` | Validate URL format and parse its parts (no fetching). |
| `word_count` | Word, character, sentence, paragraph and reading-time statistics for text. |

### `finance` (11 tools)

| Tool | What it does |
| --- | --- |
| `compound_interest` | Compound interest future value with optional monthly contribution. |
| `invoice_late_fee` | Late fee on an invoice: flat percent or annual-rate pro-rata by days late. |
| `irr` | Internal rate of return (percent) of cashflows, first entry at time 0. |
| `loan_emi` | Loan EMI / monthly payment, total paid and total interest. |
| `marketplace_fee` | Marketplace fee + net payout from sale price, fee percent and fixed fee (editable rates; check current platform fees). |
| `mortgage_payment` | Mortgage monthly payment with optional annual tax and insurance added monthly. |
| `npv` | Net present value of cashflows (first entry at time 0) at a discount rate percent. |
| `roi` | Return on investment percent and profit from initial and final amounts. |
| `sip_calculator` | SIP future value from monthly investment, expected annual return and years. |
| `validate_iban` | Validate IBAN format and mod-97 checksum (format only). |
| `zakat` | Zakat at 2.5% of zakatable wealth above nisab (provide wealth; nisab optional). |

### `dev` (26 tools)

| Tool | What it does |
| --- | --- |
| `base64_decode` | Base64-decode to text (UTF-8). |
| `base64_encode` | Base64-encode text (UTF-8). |
| `color_convert` | Convert a hex colour to RGB and HSL. |
| `contrast_ratio` | WCAG contrast ratio between two hex colours, with AA/AAA pass flags. |
| `cron_explain` | Explain a 5-field cron expression in plain English. |
| `csv_to_json` | Convert CSV (header row) to a JSON array of objects. |
| `hash_text` | Hash text with sha256 (default), sha512, sha1 or md5; returns hex digest. |
| `hex_decode` | Hex-decode to text (UTF-8). |
| `hex_encode` | Hex-encode text (UTF-8). |
| `json_format` | Pretty-print JSON. |
| `json_minify` | Minify JSON. |
| `json_to_csv` | Convert a JSON array of objects to CSV. |
| `json_to_xml` | Convert JSON to XML. |
| `json_to_yaml` | Convert JSON to YAML. |
| `json_validate` | Validate JSON; reports validity and top-level type. |
| `jwt_decode` | Decode a JWT header and payload (does not verify signature). |
| `markdown_to_html` | Convert Markdown to HTML. |
| `number_base_convert` | Convert an integer string between bases 2-36. |
| `password_strength` | Estimate password strength (processed in memory, never stored or logged). |
| `regex_test` | Test a regular expression against text; returns matches (pattern max 200 chars, text max 10000). |
| `semver_compare` | Compare two semantic versions; returns -1, 0 or 1. |
| `url_decode` | URL-decode a component. |
| `url_encode` | URL-encode a component. |
| `uuid_generate` | Generate UUID v4 values (count 1-100). |
| `xml_to_json` | Convert XML to JSON. |
| `yaml_to_json` | Convert YAML to JSON. |

The live catalogue with full input schemas is always at
`GET https://voxsheet.com/api/v1/tools` — trust that over this snapshot.

## Licence

Example code is MIT — see [LICENSE](LICENSE). The VoxSheet service itself
is not open source; this repo contains examples only.
