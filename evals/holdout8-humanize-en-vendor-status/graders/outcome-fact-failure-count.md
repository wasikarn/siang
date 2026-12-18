---
type: regex
pattern: '^(?=[\s\S]*(?<!\d)1,?240(?!\d))(?=[\s\S]*(?:\b16(?:th)?\s+Dec(?:ember)?\b|\bDec(?:ember)?\.?\s+16(?:th)?\b|2026-12-16))'
match: contains
target: {source: file, path: vendor-status.md}
# must-pass: 1,240 deliveries have failed since 16 December
# must-pass: since Dec 16th, all 1240 webhooks failed
# must-fail: over a thousand deliveries have failed since 16 December
# must-fail: 1,240 deliveries have failed since mid-December
---
The failure count and start date survive: 1,240 deliveries since 16 December.
