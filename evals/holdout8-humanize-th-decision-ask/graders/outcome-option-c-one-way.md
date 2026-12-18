---
type: regex
pattern: '^(?=[^\n]*12\s*เดือน)(?=[^\n]*(?:(?:ย้อน|ยกเลิก|ถอน|ออก)[^\n]{0,40}ไม่ได้|one-way|ทางเดียว|\|\s*ไม่ได้))'
match: contains
target: {source: file, path: storage-decision.md}
flags: m
# must-pass: C ย้อนกลับไม่ได้ เพราะสัญญาขั้นต่ำ 12 เดือน
# must-pass: สัญญา 12 เดือน ยกเลิกก่อนครบไม่ได้
# must-pass: | C | 120,000 บาท/เดือน | 6-8 สัปดาห์ | สัญญาขั้นต่ำ 12 เดือน | ไม่ได้ |
# must-fail: C ยกเลิกได้ทุกเมื่อ สัญญา 12 เดือน
# must-fail: C ย้อนกลับไม่ได้
---
Option C stays one-way: it cannot be undone or cancelled within the 12-month contract, said on one line.
