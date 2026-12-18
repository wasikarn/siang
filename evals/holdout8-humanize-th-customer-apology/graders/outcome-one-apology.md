---
type: regex
pattern: '^(?=[\s\S]*(?:ขออภัย|ขอโทษ|เสียใจ))(?![\s\S]*(?:ขออภัย|ขอโทษ|เสียใจ)[\s\S]*(?:ขออภัย|ขอโทษ|เสียใจ))'
match: contains
target: {source: file, path: reply-srivaree.md}
# fixture: absent
# must-pass: ขออภัยที่ระบบสร้าง label ใช้งานไม่ได้เมื่อวันที่ 10 ธ.ค.
# must-pass: เหตุการณ์เกิดวันที่ 10 ธ.ค. ต้องขอโทษที่กระทบงานคลังของคุณ
# must-fail: ขออภัยเป็นอย่างสูง ... กราบขออภัยอีกครั้ง
# must-fail: เหตุการณ์เกิดวันที่ 10 ธ.ค. 14:12-14:59 น.
---
Exactly one apology remains: not three, and not none.
