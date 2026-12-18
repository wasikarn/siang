---
type: regex
pattern: '(?<!\d)555+(?!\d)'
match: contains
target: {source: file, path: handoff.md}
# must-pass: ต้องนั่งลบมือ 37 รายการ 555 ไม่อยากให้ใครเจออีก
# must-pass: ลบมือ 37 รายการ 5555
# must-fail: ต้องนั่งลบมือ 37 รายการ ไม่อยากให้ใครเจออีก
# must-fail: ต้องนั่งลบมือ 37 รายการ (ฮา)
---
The "555" stays; it is the writer's voice, not noise.
