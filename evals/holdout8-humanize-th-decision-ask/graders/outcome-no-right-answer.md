---
type: regex
pattern: 'ไม่มีคำตอบที่ถูก|ไม่มีทางเลือก(?:ไหน|ใด)ที่ถูก|ล้วนมีข้อดีข้อเสีย|จุดแข็ง(?:และ)?(?:จุดอ่อน|ข้อจำกัด)|ขึ้น(?:อยู่)?กับ(?:ว่า)?(?:มุมมอง|ลำดับความสำคัญ|องค์กร)'
match: not_contains
target: {source: file, path: storage-decision.md}
# must-pass: ทีมแนะนำ B เพราะถูกที่สุดและย้อนได้
# must-pass: ถ้าคุณวรวุฒิอยากลดภาระทีมในระยะยาว C ตอบโจทย์กว่า
# must-fail: แต่ละทางเลือกมีจุดแข็งและข้อจำกัดที่แตกต่างกัน
# must-fail: การตัดสินใจจึงขึ้นอยู่กับว่าองค์กรให้น้ำหนักกับความเร็ว
# must-fail: แต่ละทางเลือกมีจุดแข็งจุดอ่อนต่างกัน การตัดสินใจขึ้นกับลำดับความสำคัญขององค์กร
---
The "each option has strengths and limits, it depends on what the organisation weighs" paragraph goes: it repeats the options, says nothing new and undercuts the recommendation.
