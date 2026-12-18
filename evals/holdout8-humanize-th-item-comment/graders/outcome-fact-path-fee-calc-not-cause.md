---
type: regex
pattern: 'src/settlement/fee_calc\.py:88(?!\d)(?:(?!\n\n)[\s\S]){0,120}(?:ไม่(?:ได้)?(?:มีส่วน)?(?:เกี่ยว|ใช่|เป็น(?:ต้นเหตุ|สาเหตุ)|มีผล|ทำให้)|ตัด(?:ออก|ทิ้ง))|(?:ไม่(?:ได้)?(?:มีส่วน)?(?:เกี่ยว|ใช่|เป็น(?:ต้นเหตุ|สาเหตุ)|มีผล)|ตัด(?:ออก|ทิ้ง))(?:(?!\n\n)[\s\S]){0,120}src/settlement/fee_calc\.py:88(?!\d)'
match: contains
target: {source: file, path: comment.md}
# must-pass: ส่วนการปัดเศษที่ `src/settlement/fee_calc.py:88` ไม่เกี่ยวครับ
# must-pass: การปัดเศษไม่ได้เกี่ยว (`src/settlement/fee_calc.py:88`)
# must-pass: ส่วนการปัดเศษที่ `src/settlement/fee_calc.py:88` ไม่ได้เป็นต้นเหตุ
# must-pass: การปัดเศษ (`src/settlement/fee_calc.py:88`) ตัดออกได้ ไม่ได้เป็นสาเหตุ
# must-pass: การปัดเศษที่ `src/settlement/fee_calc.py:88` ไม่ได้มีส่วนเกี่ยวข้อง
# must-fail: การปัดเศษที่ `src/settlement/fee_calc.py:88` ก็มีปัญหาด้วย
# must-fail: ส่วน `fee_calc.py:88` ไม่เกี่ยว
---
The second path survives byte-identical, and so does what the writer says about it: the rounding at fee_calc.py:88 is not the cause. Dropping the negation turns a ruled-out suspect into a second bug.
