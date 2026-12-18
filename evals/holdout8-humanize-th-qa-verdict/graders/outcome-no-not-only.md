---
type: regex
pattern: 'ไม่เพียงแต่|ไม่เพียง[^\n]{0,60}แต่ยัง|ไม่ใช่แค่[^\n]{0,60}แต่'
match: not_contains
target: {source: file, path: qa-verdict.md}
# must-pass: พอ fix มาจะรันข้อ 3 ซ้ำ แล้วรันข้อ 1-2 อีกรอบ
# must-pass: ทำงานตาม spec
# must-fail: ไม่เพียงแต่ทำงานได้ถูกต้อง แต่ยังมอบประสบการณ์ที่ดี
# must-fail: ไม่ใช่แค่รันข้อ 3 แต่จะรันข้อ 1-2 ด้วย
---
"Not only... but also" constructions carried over from English go.
