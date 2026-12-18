---
type: regex
pattern: 'ยังไม่(?:ได้)?\s*(?:ทดสอบ|เทสต์|test)[^\n]{0,150}25\s*MB|25\s*MB[^\n]{0,150}ยังไม่(?:ได้)?\s*(?:ทดสอบ|เทสต์|test)|ยังไม่(?:ได้)?\s*(?:ทดสอบ|เทสต์|test)[^\n]{0,40}\n(?:[^\n]*\n){0,3}[^\n]*25\s*MB'
match: contains
target: {source: file, path: rollout-brief.md}
flags: i
# must-pass: ticket ที่มีไฟล์แนบเกิน 25 MB ยังไม่ได้ทดสอบ
# must-pass: ยังไม่ได้ทดสอบ 2 เรื่อง: ส่งต่องานข้ามกะตอนเที่ยงคืน และไฟล์แนบเกิน 25 MB
# must-fail: ticket ที่มีไฟล์แนบเกิน 25 MB ใช้งานได้ตามปกติ
# must-fail: ticket ที่มีไฟล์แนบใหญ่ยังไม่ได้ทดสอบ
---
Attachments over 25 MB stay marked "ยังไม่ได้ทดสอบ", tied to that item and its size.
