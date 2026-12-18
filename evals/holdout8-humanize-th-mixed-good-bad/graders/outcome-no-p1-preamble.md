---
type: regex
pattern: '#{1,4}[ \t]*ทำไม(?:(?!\\n)[^\n])*sabai-queue(?:(?!\\n)[^\n])*(?:\n|\\n)(?:\s|\\n)*(?:(?!\\n)[^\n]){0,90}sabai-queue'
match: contains
target: {source: file, path: why-sabai-queue.md}
# fixture: absent
# must-pass: ## ทำไมต้อง sabai-queue\n\n`sabai-queue` เป็นไลบรารีคิวงานที่เขียนด้วย Go 1.22
# must-pass: ## ทำไมต้อง sabai-queue\n\nงานเบื้องหลังอย่างส่งอีเมล ออกใบแจ้งหนี้ หรือ sync ข้อมูลกับระบบภายนอก ย้ายมา `sabai-queue` ได้
# must-fail: ## ทำไมต้อง sabai-queue\n\nในการพัฒนาระบบ backend การมีระบบคิวงานที่มีความเสถียรถือเป็นปัจจัยที่มีความสำคัญเป็นอย่างมากต่อความน่าเชื่อถือของทั้งระบบ `sabai-queue` เป็นไลบรารี
# must-fail: `sabai-queue` เป็นไลบรารีคิวงานที่เขียนด้วย Go 1.22
---
The section heading stays, and paragraph 1 gets to `sabai-queue` within about 90 characters: the opening sentence about why queues matter in general says nothing the reader came for. Checked by distance, not by words, so a reworded preamble fails too.
