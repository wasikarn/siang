---
type: regex
pattern: '^(?![\s\S]*(?:^|\n|\\n)[ \t]*#)'
match: contains
target: {source: file, path: handoff.md}
# must-pass: ต้น ฝากงานต่อนะ\nsync-stock ย้ายไปเกินครึ่งแล้ว
# must-pass: ต้น ฝากงานต่อช่วงที่เราลานะ ตั๋ว INF-772
# must-fail: ## ฝากงาน\nต้น ฝากงานต่อนะ
# must-fail: ต้น ฝากงานต่อนะ\n### ข้อควรระวัง
---
No heading is added to a two-person chat note.
