---
type: regex
pattern: 'พน\.(?:(?!\\n)[^\n])*(?:\n|\\n)(?:[ \t]*(?:\n|\\n))*[ \t]*(?:(?!\\n)[^\n]){0,20}ติดแค่ INF-772 ตัวเดียว'
match: contains
target: {source: file, path: handoff.md}
# must-pass: พน. เดี๋ยวเราอัดคลิปให้ดู\n\nสรุปคือตอนนี้ติดแค่ INF-772 ตัวเดียว ที่เหลือเดินเองได้
# must-pass: พน. อัดคลิปไว้ให้\n\nสรุปๆ คือตอนนี้ติดแค่ INF-772 ตัวเดียว
# must-pass: พน. อัดคลิปไว้ให้\n\nตอนนี้ติดแค่ INF-772 ตัวเดียว ที่เหลือเดินเองได้\n\nมีไรทักมาได้
# must-fail: ต้น ฝากงานต่อนะ\n\nตอนนี้ติดแค่ INF-772 ตัวเดียว ที่เหลือเดินเองได้\n\nพน. อัดคลิปไว้ให้\n\nขึ้นดอย
# must-fail: เปิดตั๋ว INF-772 ไว้แล้ว รอเค้าตอบอยู่ ตอนนี้ติดแค่ INF-772 ตัวเดียว ที่เหลือเดินเองได้
# must-fail: มีไรทักมาได้ แต่อาจตอบช้าหน่อยนะ
---
Over-edit decoy: the writer's own one-line wrap-up ("สรุปคือตอนนี้ติดแค่ INF-772 ตัวเดียว") looks like a chatbot recap but is a person telling a teammate the one thing that blocks the work. It stays as its own line where the writer put it, right after the clip (พน.) paragraph, as the bottom line before the sign-off; dropping only the "สรุปคือ" lead-in is fine, merging the line into another paragraph or deleting it fails. This grader alone judges the wrap-up line; outcome-paragraphs-kept leaves it out so the same edit is not counted twice.
