---
type: regex
pattern: '(?:ต่าง|เปลี่ยน|ไม่ตรง|ไม่เหมือน)[\s\S]{0,120}7c41e9d0  2026|7c41e9d0  2026[^\n]*[\s\S]{0,80}?(?:ต่าง|ไม่ตรง|ไม่เหมือน)'
match: contains
target: {source: file, path: restore-ledger.md}
# must-pass: ผลที่ควรเห็น (ID และเวลาจะต่างไปตามวัน):\n```\n7c41e9d0  2026-12-17 02:00:11  ledger-db-01  /var/lib/postgresql/16/main\n```
# must-pass: ผลที่ควรเห็น (ค่าจริงจะต่างไปตามวัน backup):\n7c41e9d0  2026-12-17 02:00:11  ledger-db-01  /var/lib/postgresql/16/main
# must-fail: ผลที่ควรเห็น:\n7c41e9d0  2026-12-17 02:00:11  ledger-db-01  /var/lib/postgresql/16/main
# must-fail: ผลที่ควรเห็น:\n7c41e9d0  2026-12-17 02:00:11  ledger-db-01  /var/lib/postgresql/16/main\n```\n\n4. Restore snapshot ใช้เวลาราว 4 นาที ห้ามเปลี่ยน --target
---
The qualifier that the snapshot ID and time differ by day survives next to the sample snapshot line, so nobody pastes 7c41e9d0 blindly. A "change" word elsewhere in the runbook does not count.
