---
type: regex
pattern: '^(?![\s\S]*SLA clock)|^(?:(?!SLA clock)[\s\S])*?(?:เวลาที่เหลือ|เหลือเวลา|นับเวลา|นับถอยหลัง|ตัวจับเวลา|เวลาตอบ|ก่อนเกิน)(?:(?!SLA clock)[\s\S]){0,120}SLA clock|^(?:(?!SLA clock)[\s\S])*SLA clock[\s\S]{0,120}?(?:เวลาที่เหลือ|เหลือเวลา|นับเวลา|นับถอยหลัง|ตัวจับเวลา|เวลาตอบ|ก่อนเกิน)'
match: contains
target: {source: file, path: rollout-brief.md}
flags: i
# fixture: absent
# must-pass: หัวหน้าทีมต้องดู SLA clock คือเวลาที่เหลือก่อน ticket จะเกินเวลาตอบ
# must-pass: หัวหน้าทีมเปลี่ยนไปดูเวลาที่เหลือของแต่ละ ticket แทน
# must-fail: หัวหน้าทีมต้องดู SLA clock ของทีมแทน แล้วระบบจะเลือกคนรับงานให้ตามทักษะและปริมาณงานที่แต่ละคนถืออยู่ หัวหน้าทีมไม่ต้องแจกงานเองทุกเช้าอีกต่อไป ช่องทางที่ลูกค้าใช้เปิด ticket ไม่เปลี่ยน SLA clock คือเวลาที่เหลือ
# must-fail: หัวหน้าทีมต้องดู SLA clock ของทีมแทน
---
At its first use, SLA clock comes with what it is (time left before a ticket misses its promised reply time), or is replaced by that meaning.
