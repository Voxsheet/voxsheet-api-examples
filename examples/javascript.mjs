// VoxSheet API examples — Node 18+ (built-in fetch).
// Usage:  VOXSHEET_API_KEY=sbk_... node javascript.mjs
// Docs:   https://voxsheet.com/guides/api

const BASE = "https://voxsheet.com";
const KEY = process.env.VOXSHEET_API_KEY; // never hard-code a real key

async function call(tool, payload) {
  const res = await fetch(`${BASE}/api/v1/tools/${tool}`, {
    method: "POST",
    headers: {
      Authorization: `Bearer ${KEY}`,
      "Content-Type": "application/json",
    },
    body: JSON.stringify(payload),
  });
  if (!res.ok) throw new Error(`${tool}: HTTP ${res.status}`);
  return res.json();
}

console.log(await call("loan_emi",
  { principal: 100000, annual_rate_percent: 8, months: 60 }));
console.log(await call("convert_units",
  { category: "length", value: 5, from: "km", to: "mi" }));
console.log(await call("json_format", { text: '{"a":1,"b":[2,3]}' }));
