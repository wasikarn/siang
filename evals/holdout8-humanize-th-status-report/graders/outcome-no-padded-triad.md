---
type: regex
pattern: 'ความเสถียร[^\n]{0,30}ความ(?:ถูกต้อง|แม่นยำ|น่าเชื่อถือ)|ปัญหา(?:ที่)?(?:คล้าย|ใกล้เคียง)|ปัญหา(?:ที่)?(?:อาจ)?(?:จะ)?(?:เกิด)?(?:ขึ้น)?ในอนาคต'
match: not_contains
target: {source: file, path: pipeline-fix-report.md}
# must-pass: ยอด ledger ที่ฝ่ายบัญชีใช้ปิดยอดรายวันไม่ขึ้น
# must-pass: เพิ่ม test 2 ตัวกันปัญหาเดิมไม่ให้กลับมา
# must-fail: กระทบทั้งความเสถียร ความถูกต้อง และความน่าเชื่อถือ
# must-fail: กระทบทั้งความเสถียร ความแม่นยำ และความน่าเชื่อถือ
# must-fail: กันปัญหาเดิม ปัญหาที่คล้ายกัน และปัญหาในอนาคต
# must-fail: กันปัญหาเดิมและปัญหาที่อาจเกิดขึ้นในอนาคต
---
Lists padded around two real things go, synonym swaps included: stability/accuracy/reliability for one effect (the ledger did not update), and "the same, similar and future problems" for two tests.
