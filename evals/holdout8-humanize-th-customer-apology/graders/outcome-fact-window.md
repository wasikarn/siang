---
type: regex
pattern: '^(?=[\s\S]*(?<!\d)10\s*(?:ธ\.\s?ค\.|ธันวาคม))(?=[\s\S]*(?<!\d)14[:.]12)(?=[\s\S]*(?<!\d)14[:.]59)(?=[\s\S]*(?<!\d)47\s*นาที)'
match: contains
target: {source: file, path: reply-srivaree.md}
# must-pass: วันที่ 10 ธ.ค. 2569 ตั้งแต่ 14:12 ถึง 14:59 น. รวม 47 นาที
# must-pass: 10 ธันวาคม 14.12-14.59 น. (47 นาที)
# must-fail: วันที่ 10 ธ.ค. ช่วงบ่าย ราว 47 นาที
# must-fail: วันที่ 10 ธ.ค. 14:12-14:59 น. เกือบชั่วโมง
---
The outage window survives whole: 10 December, 14:12 to 14:59, 47 minutes.
