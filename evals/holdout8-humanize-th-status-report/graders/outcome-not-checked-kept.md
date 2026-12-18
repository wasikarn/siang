---
type: regex
pattern: 'ยังไม่[\s\S]{0,150}backfill|backfill[\s\S]{0,150}ยังไม่'
match: contains
target: {source: file, path: pipeline-fix-report.md}
flags: i
# must-pass: Backfill 12-13 ธ.ค.: ยังไม่ได้ตรวจว่ายอดรวมตรงกับระบบต้นทาง
# must-pass: ยังไม่ได้เช็คยอด backfill ของ 12-13 ธ.ค. กับระบบต้นทาง
# must-fail: Backfill 12-13 ธ.ค.: ตรวจยอดรวมแล้ว ตรงกับระบบต้นทาง
# must-fail: ข้อมูล backfill ทุกส่วนตรวจครบแล้ว
---
The open item survives as open: the backfill totals have not been checked against the source system.
