---
type: regex
pattern: 'ครับ(?:[\s\S]*?ครับ){4}'
match: not_contains
target: {source: file, path: comment.md}
# must-pass: เจอต้นเหตุแล้วครับ ... ยังไม่ได้ลองบน staging นะครับ ... คอมเมนต์ก่อนผมเขียนผิดครับ
# must-pass: อัปเดต SETL-212 ครับ\n\nไม่เกี่ยวกับปัญหานี้ครับ\n\nยังไม่ได้ลองบน staging ครับ\n\nรอนิดนึงครับ
# must-pass: ต้นเหตุอยู่ที่ batch_runner.py:214 แก้ใน a3f91c2 แล้ว ยังไม่ได้ลองบน staging
# must-fail: พบต้นเหตุครับ ไม่เกี่ยวครับ ได้ exit code 0 ครับ ยังไม่ได้ลองบน staging ครับ ตรงนี้ครับ
# must-fail: ครับ ครับ ครับ ครับ ครับ
---
"ครับ" on almost every sentence (8 in the fixture) is a habit carried from spoken politeness into a written comment. About one per paragraph (up to 4) reads naturally in a comment this long; 5 or more fails.
