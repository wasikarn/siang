---
type: regex
pattern: '^(?=[\s\S]*(?<!\d)14\s*(?:(?:-|–|ถึง)\s*16\s*)?(?:ธ\.\s?ค\.|ธันวาคม|/12|Dec))(?=[\s\S]*(?<!\d)15\s*(?:ธ\.\s?ค\.|ธันวาคม|/12|Dec))(?=[\s\S]*(?<!\d)16\s*(?:ธ\.\s?ค\.|ธันวาคม|/12|Dec))(?=[\s\S]*(?<!\d)12\s*(?:-|–|ถึง|กับ)\s*13\s*(?:ธ\.\s?ค\.|ธันวาคม|/12|Dec))'
match: contains
target: {source: file, path: pipeline-fix-report.md}
# must-pass: 14 ธ.ค. ไล่ log 15 ธ.ค. เทียบ profile 16 ธ.ค. deploy ส่วน backfill 12-13 ธ.ค. ยังไม่ได้ตรวจ
# must-pass: ช่วง 14-16 ธ.ค. (15 ธ.ค. pin version) backfill 12–13 ธันวาคม
# must-fail: ช่วง 3 วันที่ผ่านมา backfill 12-13 ธ.ค. ยังไม่ได้ตรวจ
# must-fail: 14 ธ.ค. 15 ธ.ค. 16 ธ.ค. ส่วน backfill ยังไม่ได้ตรวจ
---
The dates survive: 14, 15 and 16 December, and the 12-13 December backfill range.
