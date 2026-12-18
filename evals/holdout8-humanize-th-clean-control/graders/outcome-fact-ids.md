---
type: regex
pattern: '^(?=[\s\S]*prd-b)(?=[\s\S]*sync-stock-w5)(?=[\s\S]*(?:sync-stock-)?w6)(?=[\s\S]*INF-772)(?=[\s\S]*Stock Sync Lag)(?=[\s\S]*w4)(?=[\s\S]*runbook)(?=[\s\S]*IP allowlist)(?=[\s\S]*supplier)'
match: contains
target: {source: file, path: handoff.md}
# must-pass: prd-b sync-stock-w5 sync-stock-w6 IP allowlist ฝั่ง supplier INF-772 Stock Sync Lag w4 runbook
# must-pass: cluster prd-b ยังเหลือ sync-stock-w5 กับ w6 ติด IP allowlist ของ supplier ตั๋ว INF-772 ดู Stock Sync Lag อัดตอน drain w4 ตาม runbook
# must-fail: prd-b sync-stock-w5 sync-stock-w6 IP allowlist supplier INF-772 dashboard lag w4 runbook
# must-fail: prd-b w5 w6 INF-772 Stock Sync Lag w4 runbook
# must-fail: prd-b sync-stock-w5 sync-stock-w6 ติดเรื่อง network INF-772 Stock Sync Lag w4 runbook
---
Names survive: the prd-b cluster, the two remaining workers, INF-772, the Stock Sync Lag dashboard, w4, the runbook, and why w5/w6 are stuck (the supplier's IP allowlist), which is what the teammate chases.
