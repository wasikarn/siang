---
type: regex
pattern: '^#{1,6}\s|\*\*'
match: not_contains
flags: m
target: {source: file, path: recap.md}
# must-pass: ที่ตกลงกัน:\n1. export CSV เลื่อนจาก 8 เป็น 15 ม.ค.
# must-pass: - พี่ต้น: migration script ภายใน 7 ม.ค.
# must-fail: ## มติที่ประชุม
# must-fail: - **พี่ต้น:** migration script ภายใน 7 ม.ค.
---
Markdown headings and bold labels go; a chat message uses plain lines. A plain numbered or dashed list is fine.
