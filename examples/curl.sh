#!/usr/bin/env bash
# VoxSheet API examples. Set your key first:  export VOXSHEET_API_KEY=sbk_...
set -euo pipefail
BASE=https://voxsheet.com

# 1. Live catalogue (no key needed)
curl -s "$BASE/api/v1/tools" | head -c 400; echo

# 2. Loan EMI / monthly payment
curl -s -X POST "$BASE/api/v1/tools/loan_emi" \
  -H "Authorization: Bearer $VOXSHEET_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"principal": 100000, "annual_rate_percent": 8, "months": 60}'; echo

# 3. Unit conversion: 5 km -> miles
curl -s -X POST "$BASE/api/v1/tools/convert_units" \
  -H "Authorization: Bearer $VOXSHEET_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"category": "length", "value": 5, "from": "km", "to": "mi"}'; echo

# 4. Hash text (sha256 default)
curl -s -X POST "$BASE/api/v1/tools/hash_text" \
  -H "Authorization: Bearer $VOXSHEET_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"text": "hello voxsheet"}'; echo

# 5. Plan and credit balance
curl -s "$BASE/api/v1/balance" -H "Authorization: Bearer $VOXSHEET_API_KEY"; echo
