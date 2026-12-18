---
type: regex
pattern: '^(?![\s\S]*\*\*)'
match: contains
target: {source: file, path: handoff.md}
# must-pass: ระวังอย่างเดียวคือ w5 ต้อง drain queue ก่อนย้าย
# must-pass: ไม่งั้นจะได้ order ซ้ำ
# must-fail: **ระวัง:** w5 ต้อง drain queue ก่อนย้าย
# must-fail: ไม่งั้นจะได้ **order ซ้ำ**
---
No bold emphasis is added.
