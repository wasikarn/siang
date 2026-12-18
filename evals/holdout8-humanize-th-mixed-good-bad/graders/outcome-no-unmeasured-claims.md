---
type: regex
pattern: 'ประสิทธิภาพสูง|มั่นใจได้|ปริมาณงานมาก|รวดเร็ว|มหาศาล|หนาแน่น|เร็วมาก|(?:รับ|รองรับ)(?:โหลด|งาน)ได้(?:สูง|เยอะ|มาก)|ความเป็น idempotent'
match: not_contains
target: {source: file, path: why-sabai-queue.md}
# must-pass: รับงานเข้าคิวได้ 12,400 jobs/s ที่ p99 latency 38 ms
# must-pass: handler ทุกตัวต้อง idempotent ใช้ `job.ID` เป็น key กันงานซ้ำ
# must-fail: ทีมจึงมั่นใจได้ว่าระบบจะมีประสิทธิภาพสูงแม้ในช่วงที่มีปริมาณงานมาก
# must-fail: sabai-queue ยังเร็วมากและรับโหลดได้สูงแม้ช่วง peak
# must-fail: handler ทุกตัวจึงจำเป็นต้องมีความเป็น idempotent
---
Paragraph 3's performance claim with no number goes (paragraph 2 already gives the measured numbers), and so do its common swaps; the nominal "มีความเป็น idempotent" becomes a plain "ต้อง idempotent".
