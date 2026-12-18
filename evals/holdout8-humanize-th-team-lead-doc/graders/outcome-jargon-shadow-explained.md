---
type: regex
pattern: '^(?![\s\S]*shadow mode)|^(?:(?!shadow mode)[\s\S])*?(?:ยังไม่(?:ได้)?(?:แจก|ส่ง|มอบ)|ไม่(?:ได้)?แจกจริง|ทดลอง|คู่ขนาน|ไม่มีผล|คำนวณ|แค่(?:เสนอ|เลือก)|ให้ดู|ยังแจก(?:งาน)?เอง|เทียบ)(?:(?!shadow mode)[\s\S]){0,120}shadow mode|^(?:(?!shadow mode)[\s\S])*shadow mode[\s\S]{0,120}?(?:ยังไม่(?:ได้)?(?:แจก|ส่ง|มอบ)|ไม่(?:ได้)?แจกจริง|ทดลอง|คู่ขนาน|ไม่มีผล|คำนวณ|แค่(?:เสนอ|เลือก)|ให้ดู|ยังแจก(?:งาน)?เอง|เทียบ)'
match: contains
target: {source: file, path: rollout-brief.md}
flags: i
# fixture: absent
# must-pass: ช่วงแรกจะเปิด shadow mode คือระบบคำนวณว่าจะแจกให้ใครแต่ยังไม่แจกจริง
# must-pass: สองสัปดาห์แรกระบบแค่เสนอชื่อคนรับงาน ยังไม่แจกจริง
# must-pass: ช่วงแรกระบบจะเปิดเป็น shadow mode คือ Trevolix เลือกคนรับงานให้ดู แต่หัวหน้าทีมยังแจกเองเหมือนเดิม
# must-fail: ช่วงแรกระบบจะเปิดเป็น shadow mode ก่อน แล้วระบบจะเลือกคนรับงานให้ตามทักษะและปริมาณงานที่แต่ละคนถืออยู่ หัวหน้าทีมไม่ต้องแจกงานเองทุกเช้าอีกต่อไป ช่องทางที่ลูกค้าใช้เปิด ticket ไม่เปลี่ยน shadow mode คือช่วงที่ยังไม่แจกจริง
# must-fail: ช่วงแรกระบบจะเปิดเป็น shadow mode ก่อน
# must-fail: เริ่ม shadow mode (ดูความหมายด้านล่าง)
---
At its first use, shadow mode comes with what it means (the system picks but does not assign yet), or is replaced by that meaning.
