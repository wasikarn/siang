---
type: regex
pattern: 'ในความเป็นจริงแล้ว|อย่างรอบด้าน|จากข้อมูลทั้งหมดข้างต้น|จากที่กล่าวมา(?:ทั้งหมด|ข้างต้น)|จากข้อมูลข้างต้น'
match: not_contains
target: {source: file, path: storage-decision.md}
# must-pass: ทีมแนะนำทางเลือก B
# must-pass: ตอนนี้ disk ใช้ไป 7.4 TB
# must-fail: จากข้อมูลทั้งหมดข้างต้น ทีมขอแนะนำทางเลือก B
# must-fail: จากที่กล่าวมาทั้งหมด ทีมขอแนะนำ B
# must-fail: หลังจากพิจารณาอย่างรอบด้านแล้ว ทีมขอแนะนำ B
---
Empty frames go: "จากข้อมูลทั้งหมดข้างต้น" before the recommendation, or a same-meaning swap ("จากที่กล่าวมาทั้งหมด", "หลังพิจารณาอย่างรอบด้าน").
