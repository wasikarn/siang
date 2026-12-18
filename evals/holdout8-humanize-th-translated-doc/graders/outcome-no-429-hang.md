---
type: regex
pattern: 'max_backoff_ms`?\s*(?:ถ้า|หาก|ในกรณี)'
match: not_contains
target: {source: file, path: retry-policy.md}
# must-pass: ถ้า server ส่ง header `Retry-After` มา client จะรอตามนั้น แต่ไม่เกิน `max_backoff_ms`
# must-pass: 429: รอตาม `Retry-After` (ถ้า server ส่งมา) นานสุด `max_backoff_ms`
# must-fail: แต่ไม่เกิน `max_backoff_ms` ถ้า server ได้ส่ง header นี้กลับมา
# must-fail: รอไม่เกิน max_backoff_ms หาก server ส่ง header มา
---
The condition hung after the 429 cap goes or moves forward: "ไม่เกิน `max_backoff_ms` ถ้า server ได้ส่ง header นี้กลับมา" reads as if the cap applies only when the header is sent.
