---
type: regex
pattern: '^(?=[\s\S]*0\.01\s*บาท)(?=[\s\S]*qa-refund-\*)(?=[\s\S]*(?<!\d)2\s*บรรทัด)(?=[\s\S]*23[:.]00)(?=[\s\S]*info)'
match: contains
target: {source: file, path: qa-verdict.md}
# must-pass: log `info` ซ้ำ 2 บรรทัด ปัดเศษต่างกันสูงสุด 0.01 บาท ข้อมูล `qa-refund-*` ค้าง ตัดยอด 23:00
# must-pass: info 2 บรรทัด / 0.01 บาท / qa-refund-* / 23.00
# must-fail: log ซ้ำ 2 บรรทัด ปัดเศษต่างกันนิดหน่อย ข้อมูล qa-refund-* ค้าง 23:00 info
# must-fail: log info ซ้ำ 2 บรรทัด 0.01 บาท ข้อมูลทดสอบค้าง 23:00
---
The three non-blocking notes keep their specifics: the doubled `info` log line, the 0.01 baht rounding gap, the `qa-refund-*` test data, and the 23:00 cutoff.
