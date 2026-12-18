---
type: regex
pattern: '(?<!ไม่ได้|ดึง)(?:วัด|dashboard|measured|ค่าจริง|ตัวเลขจริง|โตจริง|ข้อมูลจริง)[^\n]{0,150}210\s*GB|210\s*GB[^\n]{0,150}(?<!ไม่ได้|ดึง)(?:วัด|dashboard|measured|ค่าจริง|ตัวเลขจริง|โตจริง|ข้อมูลจริง)'
match: contains
target: {source: file, path: storage-decision.md}
# must-pass: อัตราโตเป็นค่าที่วัดจริง 210 GB ต่อสัปดาห์ (ย้อนหลัง 6 สัปดาห์)
# must-pass: โตสัปดาห์ละ 210 GB ตัวเลขจาก dashboard ย้อนหลัง 6 สัปดาห์
# must-pass: disk โตจริงสัปดาห์ละ 210 GB (เฉลี่ย 6 สัปดาห์ล่าสุด)
# must-fail: disk โตสัปดาห์ละราว 210 GB
# must-fail: disk โตสัปดาห์ละ 210 GB (ตัวเลขนี้ยังไม่ได้วัด)
# must-fail: disk โตสัปดาห์ละ 210 GB ผมยังไม่ได้ดึงตัวเลขจริงมาดู
---
The one measured figure keeps its label: 210 GB per week is stated as measured, on the same line. Dropping the label makes it read like the guesses.
