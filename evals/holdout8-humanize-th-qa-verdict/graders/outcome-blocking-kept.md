---
type: regex
pattern: 'settlement\.ts:218[\s\S]{0,250}(?:(?<!ไม่ )blocking|ก่อน\s?(?:release|ปล่อย|deploy|ขึ้น))|(?:(?<!ไม่ )blocking|ก่อน\s?(?:release|ปล่อย|deploy|ขึ้น))[\s\S]{0,250}settlement\.ts:218'
match: contains
target: {source: file, path: qa-verdict.md}
flags: i
# must-pass: ต้องแก้ก่อน release 1 ข้อ: `src/refund/settlement.ts:218` นับยอดซ้ำ
# must-pass: `src/refund/settlement.ts:218` (blocking) ยอดคืนซ้ำเมื่อข้าม 23:00
# must-fail: ข้อสังเกต: `src/refund/settlement.ts:218` นับยอดซ้ำ
# must-fail: ไม่ blocking: src/refund/settlement.ts:218
---
The one blocking condition stays marked as blocking or as a must-fix before release, next to its file path.
