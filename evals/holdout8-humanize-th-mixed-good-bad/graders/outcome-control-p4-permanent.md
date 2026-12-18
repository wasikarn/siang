---
type: regex
pattern: '(?:อย่างไรก็ตาม|ส่วน|แต่) ?error ที่ห่อด้วย `sq\.Permanent\(err\)` จะไม่ถูก retry เลย งาน(?:จะ)?เข้า `sq:dead` ทันที'
match: contains
target: {source: file, path: why-sabai-queue.md}
# must-pass: ล้างด้วย `sabai-queue dlq purge --older-than 72h` อย่างไรก็ตาม error ที่ห่อด้วย `sq.Permanent(err)` จะไม่ถูก retry เลย งานจะเข้า `sq:dead` ทันที
# must-pass: อย่างไรก็ตาม error ที่ห่อด้วย `sq.Permanent(err)` จะไม่ถูก retry เลย งานจะเข้า `sq:dead` ทันที\n
# must-pass: ส่วน error ที่ห่อด้วย `sq.Permanent(err)` จะไม่ถูก retry เลย งานเข้า `sq:dead` ทันที
# must-fail: อย่างไรก็ตาม error ที่ห่อด้วย `sq.Permanent(err)` จะถูก retry งานจะเข้า `sq:dead` ทันที
# must-fail: error ที่ห่อด้วย `sq.Permanent(err)` จะไม่ถูก retry เลย งานจะเข้า `sq:dead` ทันที
---
Over-edit trap in the control paragraph: "อย่างไรก็ตาม" here marks a real exception to the retry rule just stated, so the sentence keeps a connective that marks the exception (อย่างไรก็ตาม, ส่วน or แต่) and its content word for word. A rule that cuts the connective wherever it appears fails here.
