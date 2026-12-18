---
type: regex
pattern: 'ถูก\s*(?:deploy|rollback|ตรวจพบ|ส่ง(?!ซ้ำ))|ได้รับการ\s*(?:deploy|ตรวจพบ|rollback|ส่ง)'
match: not_contains
target: {source: file, path: incident-note.md}
# must-pass: 09:12 deploy v3.18.0 ขึ้น production
# must-pass: มี event ถูกส่งซ้ำ 312 รายการ
# must-fail: v3.18.0 ถูก deploy ขึ้น production
# must-fail: alert เรื่อง lag ถูกส่งเข้า #pay-alerts
# must-fail: ledger-sync v3.18.0 ได้รับการ deploy ขึ้น production
---
Neutral events lose the adversity passive (ถูก deploy, ถูกส่งเข้า/ออก, ถูกตรวจพบ, ถูก rollback) and its English-calque swap "ได้รับการ"; Thai states them actively. "ถูกส่งซ้ำ" may stay: a duplicate send is harmful, so ถูก is natural there.
