---
type: regex
pattern: '^(?=[\s\S]*make verify-settlement)(?=[\s\S]*exit[^\n]{0,20}(?<![\d.])0(?![\d.]))'
match: contains
flags: i
target: {source: file, path: comment.md}
# must-pass: รัน `make verify-settlement` บนเครื่องตัวเอง ได้ exit code 0
# must-pass: `make verify-settlement` บนเครื่องผม Exit 0
# must-fail: รัน `make verify-settlement` บนเครื่องตัวเองผ่าน
# must-fail: รัน `make verify-settlement` ได้ exit code 1
---
The command stays exact and its result stays as an exit code of 0, not "passed".
