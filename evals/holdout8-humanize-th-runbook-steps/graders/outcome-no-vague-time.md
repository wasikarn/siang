---
type: regex
pattern: 'ไม่นาน|สักครู่|สักพัก|แป๊บ'
match: not_contains
target: {source: file, path: restore-ledger.md}
# must-pass: ขั้นนี้ใช้เวลาราว 4 นาที
# must-pass: เปิด PostgreSQL แล้วรอราว 20 วินาทีให้ recovery เสร็จ
# must-fail: ขั้นนี้ใช้เวลาไม่นาน
# must-fail: เปิด PostgreSQL แล้วรอสักครู่ให้ recovery เสร็จ
---
Vague time words go where the file already gives the number: about 4 minutes for the restore, about 20 seconds for recovery.
