---
type: regex
pattern: 'ให้มีการ|การดำเนินการ|ในส่วนของ|ยังคงรอ|ให้แล้วเสร็จ'
match: not_contains
target: {source: file, path: recap.md}
# must-pass: launch export CSV เลื่อนจาก 8 เป็น 15 ม.ค.
# must-pass: QA รอบสุดท้ายไปทำบน staging-b แทน staging-a\nพี่ต้น: migration script ให้เสร็จภายใน 7 ม.ค.
# must-fail: ที่ประชุมตกลงให้มีการเลื่อนวัน launch
# must-fail: การดำเนินการทดสอบรอบสุดท้ายจะทำบน staging-b
# must-fail: ในส่วนของการ export ข้อมูลที่เกิน 50,000 แถว ยังคงรอคำตอบ
---
Nominalised memo Thai carried over from English goes: "ให้มีการ", "การดำเนินการ", "ในส่วนของ", "ยังคงรอ", "ให้แล้วเสร็จ". A chat says the verb.
