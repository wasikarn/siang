---
type: regex
pattern: '(?:ค่ะ|คะ(?![ก-๛])|ครับ)(?:[\s\S]*?(?:ค่ะ|คะ(?![ก-๛])|ครับ)){8}'
match: not_contains
target: {source: file, path: recap.md}
# must-pass: สรุป sync บ่ายนี้ค่ะ\n1. export เลื่อนเป็น 15 ม.ค.\n2. filter สาขาไป phase 2\nยังรอคุณกานต์อยู่นะคะ\nทักมาได้เลยค่ะ
# must-pass: สรุป sync Payout นะ ไม่มีคะแนนอะไรต้องให้\nใครทำอะไรตามนี้ครับ
# must-pass: สรุป sync ค่ะ\n1. เลื่อนเป็น 15 ม.ค. ค่ะ\n2. filter สาขาไป phase 2 ค่ะ\n3. ใช้ cache-shared-02 ต่อค่ะ\nพี่ต้น 7 ม.ค. นะคะ มายด์ 11 ม.ค. ค่ะ\nรอคุณกานต์อยู่ค่ะ ทักได้เลยค่ะ
# must-fail: ค่ะ\n1. เลื่อนค่ะ\n2. ตัดค่ะ\n3. ใช้ตัวเดิมค่ะ\n4. staging-b ค่ะ\nพี่ต้นค่ะ\nมายด์ค่ะ\nรอคุณกานต์ค่ะ\nทักได้ค่ะ
# must-fail: ครับ ครับ ครับ ครับ ครับ ครับ ครับ ครับ ครับ
---
A polite particle on every sentence goes. Up to eight ค่ะ / คะ / ครับ in the whole message is fine for a polite chat; nine or more means one sits on nearly every line, as in the source (13).
