---
type: regex
pattern: '^(?=[\s\S]*(?<!\d)502(?!\d))(?=[\s\S]*(?<!\d)503(?!\d))(?=[\s\S]*(?<!\d)504(?!\d))(?=[\s\S]*4xx)(?=[\s\S]*(?<!\d)429(?!\d))(?=[\s\S]*Retry-After[\s\S]{0,80}max_backoff_ms|[\s\S]*max_backoff_ms[\s\S]{0,80}Retry-After)'
match: contains
target: {source: file, path: retry-policy.md}
# must-pass: retry เมื่อได้ 502, 503, 504 ส่วน 4xx อื่นไม่ retry ถ้าได้ 429 จะรอตาม `Retry-After` แต่ไม่เกิน `max_backoff_ms`
# must-pass: 429 รอตาม Retry-After แต่ไม่รอนานเกิน max_backoff_ms; 502/503/504 retry; 4xx อื่นคืน error
# must-pass: - 502, 503, 504: retry\n- 4xx อื่น: ไม่ retry\n- 429: รอตาม `Retry-After`\n  นานสุดแค่ `max_backoff_ms`
# must-fail: retry เมื่อได้ 502 หรือ 503 ส่วน 4xx อื่นไม่ retry ถ้าได้ 429 จะรอตาม `Retry-After` แต่ไม่เกิน `max_backoff_ms`
# must-fail: retry เมื่อได้ 502, 503, 504 ส่วน 4xx อื่นไม่ retry ถ้าได้ 429 จะรอตาม `Retry-After`
---
Which codes retry (502, 503, 504), which do not (other 4xx), and the 429 rule with its cap: wait for Retry-After, but no longer than max_backoff_ms. The cap counts when max_backoff_ms sits within about 80 characters of Retry-After, in any wording.
