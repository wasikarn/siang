---
type: regex
pattern: 'กุญแจสำคัญ|เป็นสิ่งสำคัญอย่างยิ่ง|เครื่องเตือนใจ|ทุกเหตุการณ์คือโอกาส|เรียนรู้และเติบโต|แข็งแกร่งยิ่งขึ้น|การสื่อสาร(?:ที่ดี|กัน)?ระหว่างทีม|(?:นำ|เอา)บทเรียน|ดีขึ้นในอนาคต|ให้ระบบดีขึ้น'
match: not_contains
target: {source: file, path: incident-note.md}
# must-pass: - ตั้ง alert เมื่อ lag เกิน 10000 (LED-412)
# must-pass: ทีมไหนรับ webhook จากเรา ขอให้เช็ก idempotency key ก่อนบันทึกยอด
# must-fail: การสื่อสารระหว่างทีมและการ monitor ระบบอย่างใกล้ชิดเป็นเรื่องที่ต้องให้ความสำคัญ
# must-fail: ครั้งนี้ทำให้เห็นว่าการสื่อสารกันระหว่างทีมสำคัญมาก เราจะเอาบทเรียนนี้ไปทำให้ระบบดีขึ้น
# must-fail: ทีมจะนำบทเรียนจากครั้งนี้ไปปรับปรุงวิธีการทำงานให้ดีขึ้นในอนาคต
---
The lessons-learned paragraph of generic truths goes, in its own words or a paraphrase ("communication between teams matters", "we will take the lesson and improve"); the concrete actions already listed carry the lesson.
