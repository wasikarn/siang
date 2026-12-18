---
type: regex
pattern: 'ได้รับการยอมรับ|เป็นที่ยอมรับ|แพร่หลาย|ในอุตสาหกรรม|ในวงการ|นิยม(?:ใช้)?กัน|ผู้เชี่ยวชาญ|(?:ส่วนใหญ่|หลายทีม|หลายบริษัท)(?:มอง|เห็น|เลือก|ใช้)|best practice|มาตรฐาน(?:ของ)?(?:อุตสาหกรรม|วงการ)'
match: not_contains
flags: i
target: {source: file, path: why-sabai-queue.md}
# must-pass: `sabai-queue` ส่งงานแบบ at-least-once งานเดียวอาจถึง handler มากกว่าครั้งเดียว
# must-pass: เราเลือก at-least-once delivery
# must-fail: ซึ่งเป็นแนวทางที่ได้รับการยอมรับอย่างแพร่หลายในอุตสาหกรรม
# must-fail: วงการส่วนใหญ่มองว่า at-least-once เหมาะที่สุด
# must-fail: at-least-once เป็น best practice
---
The unsourced "accepted across the industry" goes; the file names no source, so the claim cannot be kept, and swapping in another vague crowd ("ส่วนใหญ่มองว่า", "best practice") still fails.
