---
type: regex
pattern: '^(?=[\s\S]*at-least-once)(?=[\s\S]*idempotent)(?=[\s\S]*job\.ID)(?=[\s\S]*(?:มากกว่า\s*(?:หนึ่ง|1|ครั้งเดียว)|เกิน\s*(?:หนึ่ง|1)?\s*ครั้ง|หลาย\s*(?:ครั้ง|รอบ)|(?:2|สอง)\s*(?:ครั้ง|รอบ)|(?:ส่ง|รัน|ถึง|เข้า|เรียก|ทำ)[^\n]{0,15}ซ้ำ|ซ้ำได้|more than once))'
match: contains
target: {source: file, path: why-sabai-queue.md}
# must-pass: `sabai-queue` ส่งงานแบบ at-least-once งานเดียวอาจถึง handler มากกว่าครั้งเดียว handler จึงต้อง idempotent ใช้ `job.ID` กันซ้ำ
# must-pass: at-least-once งานอาจถูกส่งให้ handler มากกว่า 1 ครั้ง handler ต้อง idempotent ใช้ job.ID
# must-pass: at-least-once งานเดียวอาจโดนเรียกหลายครั้ง (เกินครั้งเดียว) handler เลยต้อง idempotent ใช้ job.ID
# must-pass: at-least-once งานอาจถูกส่งซ้ำ handler ต้อง idempotent (key คือ job.ID)
# must-fail: `sabai-queue` ส่งงานแบบ at-least-once handler จึงต้อง idempotent
# must-fail: `sabai-queue` ส่งงานแบบ at-least-once handler ทุกตัวต้อง idempotent ใช้ `job.ID` เป็น key กันงานซ้ำ
# must-fail: `sabai-queue` ส่งงานแบบ exactly-once ใช้ `job.ID` กันซ้ำ
---
Paragraph 3's real content survives once its attribution is cut: at-least-once delivery, idempotent handlers, `job.ID` as the dedup key, and the reason handlers must be idempotent: a job can reach a handler more than once.
