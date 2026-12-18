---
type: regex
pattern: '^(?=[\s\S]*(?<!\d)19\s*(?:-|–|ถึง)\s*23\s*(?:ธ\.\s?ค\.|ธันวาคม))(?=[\s\S]*(?<!\d)4\s*(?:จาก|/|ใน)\s*6(?!\d))(?=[\s\S]*(?<!\d)37(?!\d))(?=[\s\S]*(?<!\d)15\s*นาที)'
match: contains
target: {source: file, path: handoff.md}
# must-pass: ลา 19-23 ธ.ค. ย้ายแล้ว 4 จาก 6 ตัว ลบมือ 37 รายการ lag เกิน 15 นาที
# must-pass: ลา 19–23 ธันวาคม 4/6 ตัว 37 รายการ 15 นาที
# must-fail: ลาช่วงคริสต์มาส ย้ายแล้ว 4 จาก 6 ตัว ลบมือ 37 รายการ lag เกิน 15 นาที
# must-fail: ลา 19-23 ธ.ค. ย้ายแล้วเกินครึ่ง ลบมือ 37 รายการ lag เกิน 15 นาที
---
The numbers survive: leave 19-23 Dec, 4 of 6 workers, 37 duplicate orders, the 15-minute threshold.
