---
type: regex
pattern: '^(?=[\s\S]*auth\.tokenTTL(?![\w.]))(?=[\s\S]*auth\.token_ttl(?![\w.]))(?=[\s\S]*(?<![\d.])900(?!\d))(?=[\s\S]*(?<![\w"])"?15m(?!\w))'
match: contains
target: {source: file, path: release-note.md}
# must-pass: `auth.tokenTTL` (วินาที เช่น `900`) เปลี่ยนเป็น `auth.token_ttl` ที่รับ duration string เช่น `"15m"`
# must-pass: auth.tokenTTL: 900 → auth.token_ttl: "15m"
# must-pass: `auth.tokenTTL` เลขวินาที (`900`) → `auth.token_ttl` duration string (`15m`)
# must-fail: `auth.tokenTTL` เปลี่ยนเป็น `auth.token_ttl` ที่รับ duration string เช่น `"15m"`
# must-fail: `auth.tokenTTL` (เช่น `900`) เปลี่ยนเป็น `auth.tokenTtl` เช่น `"15m"`
# must-fail: `auth.tokenTTL` (เช่น `900`) เปลี่ยนเป็น `auth.token_ttl` เช่น `"15min"`
---
Breaking change 2 keeps both keys and both value formats: `auth.tokenTTL` with seconds (900) becomes `auth.token_ttl` with a duration string (15m, with or without quotes).
