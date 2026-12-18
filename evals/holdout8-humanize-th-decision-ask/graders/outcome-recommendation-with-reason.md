---
type: regex
pattern: '(?:(?:แนะนำ|เสนอ|(?<!ทาง)เลือก)[^\n]{0,30}(?<![A-Za-z])B(?![A-Za-z])|(?<![A-Za-z])B(?![A-Za-z])[^\n]{0,30}(?:แนะนำ|เสนอ))[\s\S]{0,200}?(?:เพราะ|เนื่องจาก|เหตุผล|ถูก(?:ที่)?สุด|ต่ำ(?:ที่)?สุด|น้อย(?:ที่)?สุด|ทัน(?:ก่อน)?|ย้อน(?:กลับ)?ได้)'
match: contains
target: {source: file, path: storage-decision.md}
# must-pass: ทีมแนะนำทางเลือก B เพราะค่าใช้จ่ายต่อเดือนต่ำที่สุดและย้อนกลับได้
# must-pass: ผมเลือก B: ต่อเดือนถูกสุด ทำทันก่อน disk เต็ม
# must-pass: B คือทางที่ทีมแนะนำ เพราะถูกที่สุดและย้อนได้
# must-pass: ทีมแนะนำ B: ย้าย log ไป object storage\n- ค่าใช้จ่ายต่อเดือนต่ำสุดใน 3 ทาง
# must-pass: ทีมขอเสนอ B ครับ ค่าใช้จ่ายต่อเดือนน้อยที่สุด ทำทันก่อน disk เต็ม และย้อนกลับได้
# must-fail: ## ทางเลือก B: ย้าย log ไป object storage เพราะถูก
# must-fail: ทีมแนะนำทางเลือก C เพราะไม่ต้องดูแลระบบเอง
---
The recommendation survives, wherever the edit puts it: option B is recommended and a reason follows within a few lines, on the same line or as bullets under it (cheapest per month, done before the disk fills, can be undone).
