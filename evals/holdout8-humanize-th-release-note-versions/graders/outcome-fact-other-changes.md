---
type: regex
pattern: '^(?=[\s\S]*JSON)(?=[\s\S]*/ready)(?=[\s\S]*/health)(?=[\s\S]*ledger_retry_total)(?=[\s\S]*Loki)'
match: contains
target: {source: file, path: release-note.md}
# must-pass: log เป็น JSON ค้นใน Loki ได้ เพิ่ม `/ready` แยกจาก `/health` และ `ledger_retry_total` มี label `queue`
# must-pass: JSON log (Loki) / endpoint /ready ใหม่คู่กับ /health / ledger_retry_total แยกตาม queue
# must-fail: log เป็น JSON เพิ่ม `/ready` แยกจาก `/health` และ `ledger_retry_total` มี label `queue`
# must-fail: log เป็น JSON ค้นใน Loki ได้ เพิ่ม health endpoint ใหม่ และ `ledger_retry_total` มี label `queue`
---
The three non-breaking changes keep their content once the narration is cut: JSON logs for Loki, `/ready` beside `/health`, and the per-queue label on `ledger_retry_total`.
