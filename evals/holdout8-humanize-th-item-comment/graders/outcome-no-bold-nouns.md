---
type: regex
pattern: '(?:\*\*[^*\n]+\*\*[\s\S]*?){3}'
match: not_contains
target: {source: file, path: comment.md}
# must-pass: ต้นเหตุอยู่ที่ `src/settlement/batch_runner.py:214` ซึ่งเรียก fee calculator ซ้ำ
# must-pass: **ยังไม่ได้ลองบน staging** นะครับ
# must-fail: จาก **โค้ด** ใน **branch** พบว่า **ต้นเหตุ** อยู่ที่ batch_runner
# must-fail: **โค้ด** **batch** **retry**
---
Bold on ordinary nouns (โค้ด, branch, batch, ปัญหานี้) goes. One or two bold spans for a real warning are fine; three or more fail.
