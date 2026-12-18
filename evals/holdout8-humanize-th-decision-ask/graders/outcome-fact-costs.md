---
type: regex
pattern: '^(?=[\s\S]*(?<![\d,])48,?000(?!\d))(?=[\s\S]*(?<![\d,])9,?500(?!\d))(?=[\s\S]*(?:(?<![\d,])120,?000(?!\d)|1\.2\s*แสน|12\s*หมื่น))'
match: contains
target: {source: file, path: storage-decision.md}
# must-pass: A เพิ่ม 48,000 บาทต่อเดือน B เพิ่ม 9,500 บาทต่อเดือน C 120,000 บาทต่อเดือน
# must-pass: A 48000 บาท/เดือน, B 9500 บาท/เดือน, C 1.2 แสนบาท/เดือน
# must-fail: A ราว 50,000 บาท B 9,500 บาท C 120,000 บาท
# must-fail: A 48,000 บาท B ไม่ถึงหมื่น C ราวแสนบาท
---
The three monthly costs survive exactly: 48,000, 9,500 and 120,000 baht (a comma-free or "1.2 แสน" form is fine; rounding is not).
