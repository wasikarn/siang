---
type: regex
pattern: '^(?=[\s\S]*web UI)(?=[\s\S]*Sentinel)(?=[\s\S]*(?:(?:ไม่|ข้อจำกัด|ยังขาด|limitation)[\s\S]{0,60}priority queue|priority queue[\s\S]{0,30}ไม่))(?=[\s\S]*(?:(?:ไม่|ข้อจำกัด|ยังขาด|limitation)[\s\S]{0,60}Redis Cluster|Redis Cluster[\s\S]{0,30}ไม่))'
match: contains
flags: i
target: {source: file, path: why-sabai-queue.md}
# must-pass: ยังไม่มี priority queue ยังไม่มี web UI และใช้กับ Redis Cluster ไม่ได้ ใช้ได้กับ Redis ตัวเดียวหรือ Sentinel
# must-pass: ข้อจำกัด:\n- priority queue\n- web UI\n- Redis Cluster (ได้แค่ Redis ตัวเดียวหรือ Sentinel)
# must-fail: ข้อจำกัด: ไม่มี priority queue ใช้กับ Redis Cluster ไม่ได้ ได้แค่ Redis ตัวเดียวหรือ Sentinel
# must-fail: รองรับ priority queue, web UI, Redis Cluster และ Sentinel ครบ
---
The limitations survive the filler being cut, still stated as limits: no priority queue, no web UI, no Redis Cluster, single Redis or Sentinel only. Dropping one, or losing the negation, fails.
