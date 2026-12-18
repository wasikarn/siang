---
type: regex
pattern: 'database[^\n]{0,30}region หลัก|region หลัก[^\n]{0,30}database'
match: contains
target: {source: file, path: reply-srivaree.md}
# must-pass: สาเหตุหลักคือ database ของ region หลักล่ม
# must-pass: region หลักมี database ล่ม
# must-fail: สาเหตุหลักคือระบบขัดข้อง
# must-fail: database ล่ม
---
The known cause survives: the primary-region database went down.
