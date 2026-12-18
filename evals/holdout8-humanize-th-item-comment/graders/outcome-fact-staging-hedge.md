---
type: regex
pattern: 'ยังไม่(?:ได้)?[^\n]{0,40}staging|staging[^\n]{0,40}ยังไม่'
match: contains
target: {source: file, path: comment.md}
# must-pass: ยังไม่ได้ลองบน staging นะครับ
# must-pass: บน staging ยังไม่ได้ลอง
# must-fail: ลองบน staging แล้วผ่าน
# must-fail: รันบนเครื่องตัวเองผ่านแล้ว
---
The hedge that carries meaning survives: the fix has not been tried on staging yet. QA decides on it.
