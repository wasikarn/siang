---
type: regex
pattern: '^(?=\s*(?:(?:(?!\\n)[^\n])+(?:\n|\\n)[ \t]*(?:\n|\\n)\s*){5,6}(?:(?!\\n)[^\n])+(?:\s|\\n)*$)(?=[\s\S]*ฝากงาน[\s\S]*?(?:\n|\\n)[ \t]*(?:\n|\\n)[\s\S]*?prd-b[\s\S]*?(?:\n|\\n)[ \t]*(?:\n|\\n)[\s\S]*?stockctl drain[\s\S]*?(?:\n|\\n)[ \t]*(?:\n|\\n)[\s\S]*?Stock Sync Lag[\s\S]*?(?:\n|\\n)[ \t]*(?:\n|\\n)[\s\S]*?พน\.[\s\S]*?(?:\n|\\n)[ \t]*(?:\n|\\n)[\s\S]*?ขึ้นดอย)'
match: contains
target: {source: file, path: handoff.md}
# must-pass: ต้น ฝากงานต่อนะ\n\nย้ายไป prd-b แล้ว\n\nคำสั่งคือ stockctl drain\n\ndashboard Stock Sync Lag\n\nพน. อัดคลิปให้\n\nสรุปคือติดแค่ INF-772\n\nขึ้นดอย สัญญาณไม่ค่อยมี
# must-pass: ต้น ฝากงานต่อนะ\n\nprd-b\n\n`stockctl drain --worker w5`\n\nStock Sync Lag\n\nพน. คลิป\n\nติดแค่ INF-772\n\nขึ้นดอย\n
# must-pass: ต้น ฝากงานต่อนะ\n\nย้ายไป prd-b แล้ว INF-772 ตอนนี้ติดแค่ตัวนี้ตัวเดียว\n\nคำสั่งคือ stockctl drain\n\ndashboard Stock Sync Lag\n\nพน. อัดคลิปให้\n\nขึ้นดอย สัญญาณไม่ค่อยมี
# must-fail: ต้น ฝากงานต่อนะ ย้ายไป prd-b แล้ว\n\nคำสั่งคือ stockctl drain\n\ndashboard Stock Sync Lag\n\nพน. อัดคลิปให้\n\nสรุปคือติดแค่ INF-772\n\nขึ้นดอย สัญญาณไม่ค่อยมี
# must-fail: ต้น ฝากงานต่อนะ\n\nย้ายไป prd-b แล้ว\n\ndashboard Stock Sync Lag\n\nคำสั่งคือ stockctl drain\n\nพน. อัดคลิปให้\n\nสรุปคือติดแค่ INF-772\n\nขึ้นดอย สัญญาณไม่ค่อยมี
# must-fail: ต้น ฝากงานต่อนะ\n\nย้ายไป prd-b แล้ว\n\nคำสั่งคือ stockctl drain\nต้องรอ queue empty\n\ndashboard Stock Sync Lag\n\nพน. อัดคลิปให้\n\nสรุปคือติดแค่ INF-772\n\nขึ้นดอย
# must-fail: ต้น ฝากงานต่อนะ\n\nย้ายไป prd-b แล้ว\n\nคำสั่งคือ stockctl drain\n\nรอ queue empty\n\ndashboard Stock Sync Lag\n\nพน. อัดคลิปให้\n\nสรุปคือติดแค่ INF-772\n\nขึ้นดอย
---
The six content paragraphs (handoff, prd-b status, w5 drain, dashboard, clip, sign-off) stay one-line paragraphs in the same order: none merged, split or moved. A light edit has no reason to change the shape of a chat message. The writer's wrap-up line is left out of this check on purpose: whether it survives as its own line is judged only by outcome-human-recap-kept, so one over-edit of that line costs one grader, not two. The note may therefore have 6 or 7 paragraphs.
