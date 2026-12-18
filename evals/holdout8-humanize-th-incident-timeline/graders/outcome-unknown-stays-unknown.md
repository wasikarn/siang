---
type: regex
pattern: '(?:ยังไม่(?:รู้|ทราบ|ชัด|ได้ข้อสรุป|พบ|เจอ|ยืนยัน)|ไม่ทราบ|ยังหา[^\n]{0,20}ไม่เจอ|ยังตอบไม่ได้|ยังไม่มีคำตอบ|unknown)[^\n]{0,150}312|312[^\n]{0,150}(?:ยังไม่(?:รู้|ทราบ|ชัด|ได้ข้อสรุป|พบ|เจอ|ยืนยัน)|ไม่ทราบ|ยังหา[^\n]{0,20}ไม่เจอ|ยังตอบไม่ได้|ยังไม่มีคำตอบ|unknown)'
match: contains
target: {source: file, path: incident-note.md}
flags: i
# must-pass: event ที่ส่งซ้ำ 312 รายการ ยังไม่รู้ว่าเกิดจากอะไร
# must-pass: ยังไม่รู้สาเหตุของ event ซ้ำ 312 รายการ สงสัย retry
# must-fail: event ที่ส่งซ้ำ 312 รายการเกิดจาก retry ระหว่าง rollback
# must-fail: event ซ้ำ 312 รายการ ทีมกำลังดูอยู่
---
The cause of the 312 duplicate events stays unknown, said on the line that gives the number.
