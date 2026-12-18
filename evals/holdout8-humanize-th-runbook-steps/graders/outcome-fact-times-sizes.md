---
type: regex
pattern: '^(?=[\s\S]*(?<!\d)4\s*นาที)(?=[\s\S]*(?<!\d)20\s*วินาที)(?=[\s\S]*(?<!\d)15\s*นาที)(?=[\s\S]*(?<![\d.])38\s*GB)'
match: contains
target: {source: file, path: restore-ledger.md}
# must-pass: ทั้งหมดราว 15 นาที ขั้นที่ 4 ราว 4 นาทีสำหรับ 38 GB รอ recovery ราว 20 วินาที
# must-pass: 15 นาที / 4นาที / 38 GB / 20 วินาที
# must-fail: ทั้งหมดราว 15 นาที ขั้นที่ 4 ใช้เวลาไม่นาน สำหรับ 38 GB รอ recovery ราว 20 วินาที
# must-fail: ทั้งหมดราว 15 นาที ขั้นที่ 4 ราว 4 นาทีสำหรับ 38 GB รอสักครู่
---
The numbers survive: about 15 minutes in all, about 4 minutes for 38 GB in step 4, about 20 seconds of recovery after step 5.
