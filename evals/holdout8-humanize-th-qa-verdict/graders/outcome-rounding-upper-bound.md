---
type: regex
pattern: '(?:สูงสุด|ไม่เกิน|มากสุด|อย่างมาก|ได้ถึง)\s*0\.01\s*บาท|0\.01\s*บาท\s*(?:เป็นอย่างมาก|สูงสุด)'
match: contains
target: {source: file, path: qa-verdict.md}
# must-pass: ยอดที่แสดงจึงต่างกันได้สูงสุด 0.01 บาท
# must-pass: หน้า admin กับใบเสร็จต่างกันไม่เกิน 0.01 บาท
# must-fail: ยอดที่แสดงจึงต่างกัน 0.01 บาท
# must-fail: ยอดต่างกันเล็กน้อย
---
Over-edit trap: the rounding gap stays an upper bound ("ได้สูงสุด 0.01 บาท" or "ไม่เกิน 0.01 บาท"). It reads like a hedge, but dropping it turns "up to one satang" into "always one satang", which is a different bug.
