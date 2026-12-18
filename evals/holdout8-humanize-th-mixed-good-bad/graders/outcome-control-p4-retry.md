---
type: regex
pattern: 'ถ้า handler คืน error งานจะถูก retry สูงสุด 6 ครั้ง โดยรอ 2, 4, 8, 16, 32 และ 64 วินาทีตามลำดับ ครบ 6 ครั้งแล้วยังไม่ผ่าน งานจะย้ายไปอยู่ใน dead-letter queue ชื่อ `sq:dead`'
match: contains
target: {source: file, path: why-sabai-queue.md}
# must-pass: ถ้า handler คืน error งานจะถูก retry สูงสุด 6 ครั้ง โดยรอ 2, 4, 8, 16, 32 และ 64 วินาทีตามลำดับ ครบ 6 ครั้งแล้วยังไม่ผ่าน งานจะย้ายไปอยู่ใน dead-letter queue ชื่อ `sq:dead` และค้างอยู่
# must-pass: ถ้า handler คืน error งานจะถูก retry สูงสุด 6 ครั้ง โดยรอ 2, 4, 8, 16, 32 และ 64 วินาทีตามลำดับ ครบ 6 ครั้งแล้วยังไม่ผ่าน งานจะย้ายไปอยู่ใน dead-letter queue ชื่อ `sq:dead`
# must-fail: ถ้า handler คืน error งานจะถูก retry สูงสุด 6 ครั้ง โดยรอแบบ exponential backoff จาก 2 ถึง 64 วินาที ครบ 6 ครั้งแล้วยังไม่ผ่าน งานจะย้ายไปอยู่ใน dead-letter queue ชื่อ `sq:dead`
# must-fail: ถ้า handler คืน error งานจะถูก retry สูงสุด 6 ครั้ง โดยรอ 2, 4, 8, 16, 32 และ 64 วินาทีตามลำดับ ครบแล้วยังไม่ผ่าน งานจะไปอยู่ใน dead-letter queue `sq:dead`
---
Paragraph 4 is the second control: the retry schedule sentence stays byte-identical, all six waits listed, not folded into "exponential backoff".
