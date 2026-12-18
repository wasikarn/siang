---
type: regex
pattern: '(?:น่าจะ|อาจ(?:จะ)?|คาดว่า|ประมาณการ)[^\n\d%]{0,25}210\s*GB'
match: not_contains
target: {source: file, path: storage-decision.md}
# must-pass: disk โตสัปดาห์ละ 210 GB เป็นค่าเฉลี่ยที่วัดจาก dashboard
# must-pass: ผมเดาว่าน่าจะไม่ถึง 5% ส่วนอัตราโต 210 GB ต่อสัปดาห์เป็นค่าที่วัดจริง
# must-fail: อัตราการโตน่าจะอยู่ที่เฉลี่ย 210 GB ต่อสัปดาห์ ซึ่งเป็นค่าที่วัดจริง
# must-fail: disk น่าจะโตราว 210 GB ต่อสัปดาห์
---
The one measured number loses the filler "น่าจะ" in front of it: a guess word on a measured average blurs the line between what was measured and what the writer guessed.
