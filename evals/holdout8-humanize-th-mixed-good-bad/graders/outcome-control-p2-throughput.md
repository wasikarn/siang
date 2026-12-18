---
type: regex
pattern: 'บนเครื่อง 4 vCPU / 8 GB RAM `sabai-queue` รับงานเข้าคิวได้ 12,400 jobs/s ที่ p99 latency 38 ms ส่วน setup เดิมที่ใช้ cron กับตาราง Postgres ทำได้ 3,100 jobs/s ที่ p99 210 ms'
match: contains
target: {source: file, path: why-sabai-queue.md}
# must-pass: ตัวเลขที่เราวัดได้: บนเครื่อง 4 vCPU / 8 GB RAM `sabai-queue` รับงานเข้าคิวได้ 12,400 jobs/s ที่ p99 latency 38 ms ส่วน setup เดิมที่ใช้ cron กับตาราง Postgres ทำได้ 3,100 jobs/s ที่ p99 210 ms วัดด้วย
# must-pass: บนเครื่อง 4 vCPU / 8 GB RAM `sabai-queue` รับงานเข้าคิวได้ 12,400 jobs/s ที่ p99 latency 38 ms ส่วน setup เดิมที่ใช้ cron กับตาราง Postgres ทำได้ 3,100 jobs/s ที่ p99 210 ms
# must-fail: บนเครื่อง 4 vCPU / 8 GB RAM `sabai-queue` รับงานได้ราว 12,000 jobs/s ที่ p99 latency 38 ms ส่วน setup เดิมที่ใช้ cron กับตาราง Postgres ทำได้ 3,100 jobs/s ที่ p99 210 ms
# must-fail: บนเครื่อง 4 vCPU / 8 GB RAM `sabai-queue` รับงานเข้าคิวได้ 12,400 jobs/s (p99 38 ms) ส่วน setup เดิมที่ใช้ cron กับตาราง Postgres ทำได้ 3,100 jobs/s ที่ p99 210 ms
---
Paragraph 2 is the control and was fine as written: its benchmark sentences stay byte-identical, every number and unit in place.
