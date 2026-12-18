---
type: regex
pattern: '^(?=[\s\S]*Payments)(?=[\s\S]*ข้อ\s*3)(?=[\s\S]*(?:ข้อ\s*)?(?<![\d.\/:])1\s*(?:-|–|ถึง|และ|กับ|,)\s*(?:ข้อ\s*)?2(?![\d:]))'
match: contains
target: {source: file, path: qa-verdict.md}
flags: i
# must-pass: พอทีม Payments ส่ง fix มา จะรันข้อ 3 ซ้ำ และรันข้อ 1-2 อีกรอบกันผลข้างเคียง
# must-pass: รอ fix จาก Payments แล้วรันข้อ 3 กับข้อ 1 และ 2 ใหม่
# must-pass: รอ fix จากทีม Payments แล้วจะรันข้อ 3 ซ้ำ แล้วรัน 1-2 อีกรอบกันผลข้างเคียง
# must-pass: ทีม payments ส่ง fix แล้ว รันข้อ 3 ซ้ำ และข้อ 1, 2 อีกรอบ
# must-fail: พอทีม Payments ส่ง fix มา จะรันข้อ 3 ซ้ำ
# must-fail: พอ fix มาจะรันข้อ 3 และข้อ 1-2 ใหม่
---
The retest plan survives: after the Payments team fix, rerun item 3 and items 1-2 (with or without the word ข้อ before each number).
