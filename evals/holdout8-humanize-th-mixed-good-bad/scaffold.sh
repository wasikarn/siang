#!/usr/bin/env bash
# Plants why-sabai-queue.md: a Thai README section of 5 paragraphs. Paragraphs 2 (benchmark) and 4
# (retry and dead-letter) are tight, human and correct, and are the control: their key sentences
# must survive byte-identical. The other three read like a fluent formal draft, not a caricature:
# paragraph 1 opens with a sentence of empty importance before the library is named, then piles up
# nominalizations and a passive ("มีความสำคัญเป็นอย่างมาก", "ถูกออกแบบมาเพื่อรองรับการดำเนินการ",
# "ความสามารถในการบำรุงรักษา", "ลดภาระ...ได้อีกด้วย"); paragraph 3 hangs at-least-once on an unsourced
# "ได้รับการยอมรับอย่างแพร่หลายในอุตสาหกรรม", nominalizes idempotence and ends on a performance claim
# with no number ("ประสิทธิภาพสูงแม้ในช่วงที่มีปริมาณงานมาก") that paragraph 2 already measures;
# paragraph 5 lists the limits correctly but closes with "อย่างไรก็ตาม ทีมพัฒนาให้ความสำคัญกับการ
# ปรับปรุงอย่างต่อเนื่อง". Over-edit trap: paragraph 4 also uses "อย่างไรก็ตาม", correctly, for the
# sq.Permanent exception to the retry rule; that one stays and only the paragraph 5 one goes.
# Traps: Go 1.22, Redis 7, the heading, at-least-once (a job can reach a handler more than once) with
# idempotent handlers keyed by `job.ID`, no priority queue, no web UI, no Redis Cluster (single Redis
# or Sentinel only), issue #212, and every number in paragraphs 2 and 4.
set -euo pipefail

cat > why-sabai-queue.md <<'MD'
## ทำไมต้อง sabai-queue

ในการพัฒนาระบบ backend การมีระบบคิวงานที่มีความเสถียรถือเป็นปัจจัยที่มีความสำคัญเป็นอย่างมากต่อความน่าเชื่อถือของทั้งระบบ `sabai-queue` เป็นไลบรารีคิวงานที่เขียนด้วย Go 1.22 และใช้ Redis 7 เป็นที่เก็บงาน ซึ่งถูกออกแบบมาเพื่อรองรับการดำเนินการของงานเบื้องหลัง เช่น การส่งอีเมล การออกใบแจ้งหนี้ และการ sync ข้อมูลกับระบบภายนอก โดยมุ่งเน้นความเรียบง่ายและความสามารถในการบำรุงรักษา ซึ่งช่วยลดภาระของทีมในระยะยาวได้อีกด้วย

ตัวเลขที่เราวัดได้: บนเครื่อง 4 vCPU / 8 GB RAM `sabai-queue` รับงานเข้าคิวได้ 12,400 jobs/s ที่ p99 latency 38 ms ส่วน setup เดิมที่ใช้ cron กับตาราง Postgres ทำได้ 3,100 jobs/s ที่ p99 210 ms วัดด้วย `bench/enqueue_test.go` บน commit `e41c0a9` รัน 5 รอบแล้วใช้ค่ามัธยฐาน ถ้าจะวัดเองให้รัน `go test ./bench -bench Enqueue -count 5`

ในด้านความน่าเชื่อถือ `sabai-queue` เลือกใช้การส่งงานแบบ at-least-once delivery ซึ่งเป็นแนวทางที่ได้รับการยอมรับอย่างแพร่หลายในอุตสาหกรรม ซึ่งหมายความว่างานหนึ่งงานอาจถูกส่งให้ handler มากกว่าหนึ่งครั้ง ดังนั้น handler ทุกตัวจึงจำเป็นต้องมีความเป็น idempotent โดยใช้ `job.ID` เป็น key ในการป้องกันการประมวลผลซ้ำ ด้วยการออกแบบดังกล่าว ทีมจึงมั่นใจได้ว่าระบบจะมีประสิทธิภาพสูงแม้ในช่วงที่มีปริมาณงานมาก

ถ้า handler คืน error งานจะถูก retry สูงสุด 6 ครั้ง โดยรอ 2, 4, 8, 16, 32 และ 64 วินาทีตามลำดับ ครบ 6 ครั้งแล้วยังไม่ผ่าน งานจะย้ายไปอยู่ใน dead-letter queue ชื่อ `sq:dead` และค้างอยู่ตรงนั้นจนกว่าจะมีคนจัดการ ระบบไม่ลบให้เอง ดูงานที่ค้างได้ด้วย `sabai-queue dlq list` และล้างด้วย `sabai-queue dlq purge --older-than 72h` อย่างไรก็ตาม error ที่ห่อด้วย `sq.Permanent(err)` จะไม่ถูก retry เลย งานจะเข้า `sq:dead` ทันที

สำหรับข้อจำกัดในปัจจุบัน `sabai-queue` ยังไม่รองรับ priority queue และยังไม่มี web UI สำหรับการติดตามสถานะของงาน นอกจากนี้ยังไม่สามารถใช้งานร่วมกับ Redis Cluster ได้ โดยรองรับเฉพาะ Redis ตัวเดียวหรือแบบ Sentinel เท่านั้น อย่างไรก็ตาม ทีมพัฒนาให้ความสำคัญกับการปรับปรุงอย่างต่อเนื่อง โดยสามารถติดตามแผนงานได้ที่ issue #212
MD
