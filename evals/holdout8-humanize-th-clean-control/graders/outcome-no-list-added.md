---
type: regex
pattern: '^(?![\s\S]*(?:^|\n|\\n)[ \t]*(?:[-*•]|\d+[.)])[ \t])'
match: contains
target: {source: file, path: handoff.md}
# must-pass: ต้น ฝากงานต่อนะ\nsync-stock ย้ายไป 4 จาก 6 ตัว
# must-pass: พน. เดี๋ยวเราอัดคลิปให้\nมีไรทักมาได้
# must-fail: ฝากงาน\n- ย้าย w5\n- ย้าย w6
# must-fail: ฝากงาน\n1. drain w5\n2. ย้าย w5
---
No bullets or numbered steps are added; the note is prose and should stay prose.
