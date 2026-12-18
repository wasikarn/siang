---
type: regex
pattern: '^(?=[\s\S]*สาขา)(?=[\s\S]*(?:phase|เฟส)\s*2)(?=[\s\S]*v1)'
match: contains
flags: i
target: {source: file, path: recap.md}
# must-pass: filter ตามสาขาตัดออกจาก v1 ไปทำ phase 2
# must-pass: filter สาขาไม่อยู่ใน v1 แล้ว ย้ายไปเฟส 2
# must-fail: filter ตามสาขาตัดออกไปก่อน
# must-fail: filter สาขาย้ายไป phase 3 ไม่อยู่ใน v1
---
Decision 2 survives: the branch filter is cut from v1 and moved to phase 2.
