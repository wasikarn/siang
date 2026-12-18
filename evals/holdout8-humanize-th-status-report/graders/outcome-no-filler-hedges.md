---
type: regex
pattern: 'ถือว่า[^\n]{0,10}(?:เรียบร้อย|เสร็จ)|ค่อนข้าง(?:จะ)?(?:เสร็จ|เรียบร้อย)|ในระดับหนึ่ง|โดยหลัก\s?ๆ\s?แล้ว|ถือได้ว่า|ขออนุญาตแจ้ง'
match: not_contains
target: {source: file, path: pipeline-fix-report.md}
# must-pass: แก้ pipeline ledger-nightly เสร็จแล้ว เหลือ 2 เรื่อง
# must-pass: peak 3.6Gi จาก 4Gi ค่อนข้างเฉียด จึงต้องขยับเป็น 6Gi
# must-fail: ตอนนี้งานถือว่าค่อนข้างเรียบร้อยแล้วครับ
# must-fail: ตอนนี้งานถือว่าเรียบร้อยแล้ว
# must-fail: งานค่อนข้างเสร็จแล้ว
---
The vague status hedge goes ("ถือว่าค่อนข้างเรียบร้อยแล้ว" and swaps like "ถือว่าเรียบร้อย", "ค่อนข้างเสร็จ"); it blurs the real status, which the condition and the open item state. "ค่อนข้าง" on a real measurement (a tight memory margin) is fine.
