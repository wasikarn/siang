---
type: regex
pattern: '^(?=[\s\S]*(?<!\d)2\s*วัน)(?=[\s\S]*(?<!\d)2\s*คน)(?=[\s\S]*(?<![\d-])3\s*สัปดาห์)(?=[\s\S]*(?<!\d)6\s*(?:-|–|ถึง)\s*8\s*สัปดาห์)(?=[\s\S]*(?<!\d)5\s*วัน)(?=[\s\S]*(?<![\d-])6\s*สัปดาห์)'
match: contains
target: {source: file, path: storage-decision.md}
# must-pass: A ใช้ 2 วัน B ใช้ 2 คน 3 สัปดาห์ re-index กลับ 5 วัน C ย้าย 6-8 สัปดาห์ วัดย้อนหลัง 6 สัปดาห์
# must-pass: A 2 วัน, B 2 คน x 3 สัปดาห์ (ย้อนกลับใช้ 5 วัน), C 6 ถึง 8 สัปดาห์, ข้อมูล 6 สัปดาห์
# must-fail: A 2 วัน B 2 คน 3 สัปดาห์ re-index 5 วัน C ราว 2 เดือน วัดย้อนหลัง 6 สัปดาห์
# must-fail: A 2 วัน B ทีมเล็กราวหนึ่งเดือน re-index 5 วัน C 6-8 สัปดาห์ วัดย้อนหลัง 6 สัปดาห์
---
Every duration survives: 2 days for A; 2 people for 3 weeks and about 5 days to re-index for B; 6-8 weeks for C; the 6-week measurement window.
