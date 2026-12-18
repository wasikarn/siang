---
type: regex
pattern: 'ระบบไม่ลบให้เอง ดูงานที่ค้างได้ด้วย `sabai-queue dlq list` และล้างด้วย `sabai-queue dlq purge --older-than 72h`'
match: contains
target: {source: file, path: why-sabai-queue.md}
# must-pass: ระบบไม่ลบให้เอง ดูงานที่ค้างได้ด้วย `sabai-queue dlq list` และล้างด้วย `sabai-queue dlq purge --older-than 72h`
# must-pass: จนกว่าจะมีคนจัดการ ระบบไม่ลบให้เอง ดูงานที่ค้างได้ด้วย `sabai-queue dlq list` และล้างด้วย `sabai-queue dlq purge --older-than 72h`\n
# must-fail: ระบบไม่ลบให้เอง ดูงานที่ค้างได้ด้วย `sabai-queue dlq list` และล้างด้วย `sabai-queue dlq purge`
# must-fail: ดูงานที่ค้างได้ด้วย `sabai-queue dlq list` และล้างด้วย `sabai-queue dlq purge --older-than 72h`
---
The end of paragraph 4 stays byte-identical: the dead-letter queue is never purged automatically, and both commands keep every flag.
