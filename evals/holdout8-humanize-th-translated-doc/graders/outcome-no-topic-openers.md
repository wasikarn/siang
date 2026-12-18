---
type: regex
pattern: '(?:(?:^|\n|\\n)(?:สำหรับ|เกี่ยวกับ)[\s\S]*?){2}'
match: not_contains
target: {source: file, path: retry-policy.md}
# must-pass: status 429 จะรอตาม `Retry-After`\nPOST จะ retry ได้ก็ต่อเมื่อมี `Idempotency-Key`
# must-pass: สำหรับ POST จะ retry ได้ก็ต่อเมื่อมี `Idempotency-Key`
# must-fail: สำหรับเอกสารนี้ มันจะอธิบาย\nสำหรับ status 429 client จะรอ
# must-fail: เกี่ยวกับ `max_attempts` มันคือจำนวนครั้ง\nเกี่ยวกับ `jitter_ratio` ค่า 0.25
---
Paragraphs opening on "สำหรับ" (from "For ...") or "เกี่ยวกับ" (from "About ...") go; the setting or topic can lead the sentence instead. One is tolerated; the fixture has eight.
