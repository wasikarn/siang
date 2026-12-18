---
type: regex
pattern: '^(?=[\s\S]*(?:ยังไม่|ไม่เคย)[^\n]{0,20}(?:วัด|ทดสอบ|ลอง|เทียบ|ยืนยัน|เช็ค|ตรวจ)|[\s\S]*staging[^\n]{0,30}(?:เท่านั้น|อย่างเดียว))(?=[\s\S]*staging)(?=[\s\S]*(?:production|prod\b|ระบบจริง|traffic จริง))'
match: contains
target: {source: file, path: retry-policy.md}
# must-pass: ค่า 0.25 ยังไม่ได้วัดกับ traffic จริงของ production ตัวเลขมาจาก load test บน staging
# must-pass: jitter 0.25 ยังไม่เคยวัดกับ production ค่านี้ได้จาก staging
# must-pass: ค่า 0.25 มาจาก load test บน staging เท่านั้น ยังไม่มีผลวัดจาก production
# must-fail: ค่า 0.25 ผ่านการทดสอบบน staging และ production แล้ว
# must-fail: ค่า 0.25 มาจาก load test บน staging
---
The hedge that carries meaning stays: the 0.25 jitter has not been measured on production traffic and comes from a staging load test only.
