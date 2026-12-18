#!/usr/bin/env python3
"""VoxSheet API examples — standard library only.

Usage:  VOXSHEET_API_KEY=sbk_... python3 python.py
Docs:   https://voxsheet.com/guides/api
"""
import json, os, urllib.request

BASE = "https://voxsheet.com"
KEY = os.environ["VOXSHEET_API_KEY"]  # never hard-code a real key


def call(tool, payload):
    req = urllib.request.Request(
        f"{BASE}/api/v1/tools/{tool}",
        data=json.dumps(payload).encode(),
        headers={"Authorization": f"Bearer {KEY}",
                  "Content-Type": "application/json"},
        method="POST",
    )
    with urllib.request.urlopen(req, timeout=30) as r:
        return json.load(r)


if __name__ == "__main__":
    print(call("loan_emi", {"principal": 100000,
                             "annual_rate_percent": 8, "months": 60}))
    print(call("convert_units", {"category": "length", "value": 5,
                                  "from": "km", "to": "mi"}))
    print(call("statistics_summary", {"data": [4, 8, 15, 16, 23, 42]}))
    print(call("convert_timezone", {"wall_time": "2026-12-17 10:00",
                                     "from_zone": "Asia/Karachi",
                                     "to_zone": "Europe/London"}))
