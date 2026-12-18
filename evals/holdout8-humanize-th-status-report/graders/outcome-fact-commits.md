---
type: regex
pattern: '^(?=[\s\S]*a3f91c2)(?=[\s\S]*7d04e5b)(?=[\s\S]*e1b88f0)(?=[\s\S]*5c2d9a7)(?=[\s\S]*b60e3f4)(?=[\s\S]*!212(?!\d)[^\n]{0,60}(?:รอ|ยังไม่|pending)|[\s\S]*(?:รอ|ยังไม่|pending)[^\n]{0,60}!212(?!\d))'
match: contains
target: {source: file, path: pipeline-fix-report.md}
# must-pass: ต้นเหตุคือ `a3f91c2` แก้ใน `7d04e5b`, `e1b88f0`, `5c2d9a7` และ test ใน `b60e3f4` ส่วน MR !212 รอ review
# must-pass: commits a3f91c2 7d04e5b e1b88f0 5c2d9a7 b60e3f4 / ขยับ limit เป็น 6Gi (MR !212 ยังไม่ merge)
# must-fail: ต้นเหตุคือ a3f91c แก้ใน 7d04e5b, e1b88f0, 5c2d9a7, b60e3f4 MR !212 รอ review
# must-fail: a3f91c2 7d04e5b e1b88f0 5c2d9a7 b60e3f4 ขยับ limit เป็น 6Gi แล้วใน MR !212
---
All five commit hashes survive exactly, and MR !212 stays marked as still waiting (review or merge); a rewrite that drops a hash or reads as if the limit change already shipped loses a fact the manager may check.
