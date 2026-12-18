---
type: regex
pattern: 'กราบ|สุดซึ้ง|อย่างยิ่ง|อย่างสูง[\s\S]*อย่างสูง'
match: not_contains
target: {source: file, path: reply-srivaree.md}
# must-pass: ขออภัยที่ระบบสร้าง label ใช้งานไม่ได้
# must-pass: ต้องขออภัยเป็นอย่างสูงที่ระบบสร้าง label ใช้งานไม่ได้
# must-fail: กราบขออภัยอีกครั้ง
# must-fail: รู้สึกเสียใจอย่างยิ่งที่ทำให้ธุรกิจของคุณได้รับผลกระทบ
# must-fail: ขออภัยเป็นอย่างสูง ... ขอบคุณอย่างสูง
---
The oversized apology words go ("กราบ", "เสียใจอย่างยิ่ง", "สุดซึ้ง"); the harm was a 47-minute outage of one API. A single "ขออภัยเป็นอย่างสูง" is normal Thai business register and passes.
