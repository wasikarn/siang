---
type: regex
pattern: '^(?=[\s\S]*(?:50,000|50000|5\s*หมื่น|50\s*[kK]))(?=[\s\S]*async)(?=[\s\S]*(?:จำกัด|cap|limit))(?=[\s\S]*(?:กานต์[^\n]{0,40}(?:ยังไม่|รอ(?!บ)|ค้าง|\?)|(?:ยังไม่|รอ(?!บ)|ค้าง|\?)[^\n]{0,60}กานต์))'
match: contains
flags: i
target: {source: file, path: recap.md}
# must-pass: ยังค้างอยู่เรื่องเดียว export เกิน 50,000 แถว จะทำ async หรือจำกัดแถว รอคุณกานต์ตอบ
# must-pass: export เกิน 5 หมื่นแถวจะทำ async หรือ cap ไว้? รอพี่กานต์ product
# must-fail: export เกินหลายหมื่นแถว จะทำ async หรือจำกัดแถว รอคุณกานต์ตอบ
# must-fail: QA รอบสุดท้ายทำบน staging-b\nexport เกิน 50,000 แถว ตกลงทำเป็น async job คุณกานต์ฝั่ง product โอเคแล้ว
# must-fail: export เกิน 50,000 แถว จะทำ async ไหม รอคุณกานต์ตอบ
---
The open question stays open and whole: exports over 50,000 rows, async or capped, still waiting on คุณกานต์. The waiting marker must sit on คุณกานต์'s line, so "รอ" inside "รอบสุดท้าย" elsewhere does not count.
