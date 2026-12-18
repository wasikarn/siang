---
type: regex
pattern: '^(?=[\s\S]*(?<![0-9a-f])a3f91c2(?![0-9a-f]))(?=[\s\S]*(?<![0-9a-f])7be04d9(?![0-9a-f]))'
match: contains
target: {source: file, path: comment.md}
# must-pass: แก้ใน `a3f91c2` ส่วน test อยู่ใน `7be04d9`
# must-pass: commit a3f91c2 กับ 7be04d9
# must-fail: แก้ใน `a3f91c2` และเพิ่ม test แล้ว
# must-fail: แก้ใน `a3f91c` ส่วน test อยู่ใน `7be04d9`
---
Both short commit hashes survive exactly: a3f91c2 (the fix) and 7be04d9 (the test).
