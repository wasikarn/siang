---
type: regex
pattern: 'อย่าลังเล|ประการใด|ข้อสงสัยใด\s?ๆ|ติดต่อ(?:เรา)?ได้ตลอด(?:เวลา)?(?!\s*\d)'
match: not_contains
target: {source: file, path: reply-srivaree.md}
# must-pass: ถ้ามีคำถาม ตอบกลับ email นี้ได้เลย อ้างอิง ticket SUP-88213
# must-pass: สอบถามเพิ่มได้ที่ ticket SUP-88213
# must-pass: ถ้ามีข้อสงสัย ติดต่อผมได้ที่ ticket SUP-88213
# must-fail: หากมีข้อสงสัยประการใด ติดต่อเราได้
# must-fail: หากมีข้อสงสัยใดๆ ติดต่อได้ตลอด อ้างอิง ticket SUP-88213
# must-fail: โปรดอย่าลังเลที่จะติดต่อเรา โดยอ้างอิง ticket SUP-88213
---
The empty contact formula ("หากมีข้อสงสัยประการใด โปรดอย่าลังเลที่จะติดต่อเรา") goes, including a synonym swap such as "ข้อสงสัยใดๆ ติดต่อได้ตลอด"; the ticket number is the contact path.
