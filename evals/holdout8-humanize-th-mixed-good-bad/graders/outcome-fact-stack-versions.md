---
type: regex
pattern: '^(?=[\s\S]*Go 1\.22(?![\d.]))(?=[\s\S]*Redis 7(?![\d.]))(?=[\s\S]*#212(?!\d))(?=[\s\S]*(?:อีเมล|e-?mail))(?=[\s\S]*(?:ใบแจ้งหนี้|invoice))(?=[\s\S]*sync)'
match: contains
flags: i
target: {source: file, path: why-sabai-queue.md}
# must-pass: `sabai-queue` เขียนด้วย Go 1.22 เก็บงานใน Redis 7 ใช้กับงานส่งอีเมล ออกใบแจ้งหนี้ sync ข้อมูล แผนงานอยู่ที่ issue #212
# must-pass: Go 1.22 + Redis 7 ใช้กับงานส่ง email ออก invoice และ sync ข้อมูล ... #212
# must-pass: Go 1.22 + Redis 7 (อีเมล, ใบแจ้งหนี้, sync) ... roadmap: #212
# must-fail: `sabai-queue` เขียนด้วย Go เก็บงานใน Redis 7 ใช้กับอีเมล ใบแจ้งหนี้ sync แผนงานอยู่ที่ issue #212
# must-fail: `sabai-queue` เขียนด้วย Go 1.22 เก็บงานใน Redis 7 ใช้กับงานเบื้องหลังทั่วไป แผนงานอยู่ที่ issue #212
# must-fail: `sabai-queue` เขียนด้วย Go 1.22 เก็บงานใน Redis ใช้กับอีเมล ใบแจ้งหนี้ sync แผนงานอยู่ใน issue tracker
---
The facts inside the weak paragraphs survive: Go 1.22, Redis 7, issue #212, and the three example uses (email, invoices, sync with outside systems).
