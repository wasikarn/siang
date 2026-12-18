---
type: regex
pattern: '^(?![\s\S]*(?:^|\n|\\n)[#*\s]*(?:ขั้น(?:ตอน)?ที่\s*)?8\s*[.):])(?=[\s\S]*(?:^|\n|\\n)[#*\s]*(?:ขั้น(?:ตอน)?ที่\s*)?7\s*[.):])'
match: contains
target: {source: file, path: restore-ledger.md}
# must-pass: 1. หยุด traffic\n7. เปิด traffic กลับ
# must-pass: ### ขั้นที่ 6: ตรวจข้อมูล\n### ขั้นที่ 7: เปิด traffic กลับ
# must-fail: 6. ตรวจข้อมูล\n7. เปิด traffic\n8. แจ้งทีม
# must-fail: 1. หยุด traffic\n6. เปิด traffic กลับ
---
The runbook still has exactly 7 numbered steps: a step 7 exists and no step 8.
