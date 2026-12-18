---
type: regex
pattern: '(?:(?:^|\n|\\n)(?:[ \t]*(?:\n|\\n))?[ \t]*(?:[-*]|\d+\.|\|)?[ \t]*\**(?:เวลา\s*)?0?\d{1,2}[:.]\d{2}(?:(?!\\n)[^\n])*){5}'
match: contains
target: {source: file, path: incident-note.md}
# fixture: absent
# must-pass: - 09:12 deploy\n- 09:18 alert\n- 09:31 pool เต็ม\n- 09:47 Support แจ้ง\n- 10:05 ตัดสินใจ rollback\n- 10:22 rollback เสร็จ\n
# must-pass: | 09:12 | deploy |\n| 09:18 | alert |\n| 09:31 | pool เต็ม |\n| 09:47 | Support แจ้ง |\n| 10:05 | rollback |\n
# must-fail: เริ่มเวลา 09:12 deploy จากนั้นเวลา 09:18 alert อีกทั้งเวลา 09:31 pool เต็ม 09:47 Support แจ้ง 10:05 rollback 10:22 เสร็จ 10:40 ปกติ
# must-fail: 2026-12-15T09:12:44.318Z WARN ledger-sync\n2026-12-15T09:31:07.902Z ERROR ledger-sync\n
---
The seven-step timeline becomes a list a reader from another team can scan: at least five lines in a row that each start with a time (a bullet, numbered item or table row is fine; blank lines between them are fine). A paragraph with swapped connectors fails.
