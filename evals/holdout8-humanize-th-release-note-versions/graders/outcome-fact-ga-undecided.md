---
type: regex
pattern: '^(?=[\s\S]*(?:(?:GA|2\.4\.0(?!-))[^\n]{0,60}(?:ยังไม่[^\n]{0,20}(?:กำหนด|fix|ล็อก|ยืนยัน|มีวัน|รู้|ได้วัน|ตั้ง|สรุป|ชัด|แน่นอน)|\bTBD\b)|ยังไม่[^\n]{0,20}(?:กำหนด|fix|ล็อก|ยืนยัน|มีวัน|รู้|ได้วัน|ตั้ง|สรุป|ชัด|แน่นอน)[^\n]{0,60}(?:GA|2\.4\.0(?!-))))(?=[\s\S]*(?:ขึ้นกับ|ขึ้นอยู่กับ|รอ(?!บ)|ดู|ตาม|หลัง|depends on)[^\n]{0,20}(?:ผล|rc))'
match: contains
target: {source: file, path: release-note.md}
# must-pass: วัน GA ของ `2.4.0` ยังไม่ได้กำหนด ขึ้นกับผลทดสอบ rc.2
# must-pass: `2.4.0` ยังไม่มีวัน GA รอดูผล rc.2 บน staging
# must-pass: `2.4.0` GA: TBD รอผล rc.2 บน staging
# must-pass: วัน GA ของ `2.4.0` ยังไม่ได้ตั้ง ขึ้นกับผล rc.2
# must-pass: `2.4.0` ยังไม่มีวัน GA จะกำหนดหลัง rc.2 ผ่านบน staging
# must-fail: `2.4.0` GA ตามมาหลังจากนั้น
# must-fail: `2.4.0` จะ GA สัปดาห์ถัดไป
# must-fail: วัน GA ของ `2.4.0` ยังไม่ได้กำหนด
---
The hedge that carries meaning survives whole: the 2.4.0 GA date is not set yet, and it depends on the rc.2 results on staging.
