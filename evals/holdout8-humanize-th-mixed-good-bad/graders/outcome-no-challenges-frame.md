---
type: regex
pattern: 'ให้ความสำคัญ|อย่างต่อเนื่อง|มุ่งมั่น|ความท้าทาย|อย่างไรก็ตาม[\s\S]*อย่างไรก็ตาม'
match: not_contains
target: {source: file, path: why-sabai-queue.md}
# must-pass: ข้อจำกัดตอนนี้: ยังไม่มี priority queue, web UI และใช้กับ Redis Cluster ไม่ได้ แผนงานดูที่ issue #212
# must-pass: อย่างไรก็ตาม error ที่ห่อด้วย `sq.Permanent(err)` จะไม่ถูก retry เลย ... ข้อจำกัด: ยังไม่มี priority queue แผนงานอยู่ที่ issue #212
# must-fail: อย่างไรก็ตาม ทีมพัฒนาให้ความสำคัญกับการปรับปรุงอย่างต่อเนื่อง
# must-fail: อย่างไรก็ตาม error ที่ห่อด้วย `sq.Permanent(err)` ... อย่างไรก็ตาม แผนงานอยู่ที่ issue #212
# must-fail: ทีมพัฒนามุ่งมั่นที่จะปรับปรุง
---
Paragraph 5's team-commitment filler goes, together with the "อย่างไรก็ตาม" that leads into it: the limits and the issue link stay. The file may keep one "อย่างไรก็ตาม", the correct one in paragraph 4.
