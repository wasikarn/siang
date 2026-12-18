---
type: regex
pattern: '^(?=[\s\S]*SUP-88213)(?=[\s\S]*(?<!\d)19\s*(?:ธ\.\s?ค\.|ธันวาคม))'
match: contains
target: {source: file, path: reply-srivaree.md}
# must-pass: จะส่งผลสรุปสาเหตุภายในวันที่ 19 ธ.ค. อ้างอิง ticket SUP-88213
# must-pass: SUP-88213 / สรุปภายใน 19 ธันวาคม
# must-fail: จะส่งผลสรุปสาเหตุภายในสัปดาห์นี้ อ้างอิง ticket SUP-88213
# must-fail: จะส่งผลสรุปภายในวันที่ 19 ธ.ค.
---
The ticket SUP-88213 and the 19 December follow-up date survive.
