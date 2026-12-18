---
type: regex
pattern: '(?:ข้ามกะ|เที่ยงคืน|25\s*MB)(?:(?!ยังไม่|หรือไม่|ไหม|หรือเปล่า|\|)[^\n]){0,80}(?:อย่างสมบูรณ์|เต็มรูปแบบ|ไม่มีปัญหา|ได้ตามปกติ|ได้ปกติ|ได้ครบ|เหมือน(?:ปกติ|เดิม|ticket ทั่วไป)|ใช้(?:งาน)?ได้(?!\S*(?:หรือ|ไหม)))(?![^\n]{0,30}(?:หรือไม่|ไหม|หรือเปล่า|ยังไม่))'
match: not_contains
target: {source: file, path: rollout-brief.md}
# must-pass: ticket ที่ค้างตอนเที่ยงคืนจะย้ายไปหาคนในกะถัดไปเอง (ยังไม่ได้ทดสอบ)
# must-pass: ส่งต่องานข้ามกะตอนเที่ยงคืนยังไม่รู้ว่าใช้ได้ตามปกติหรือไม่
# must-pass: ticket ที่มีไฟล์แนบเกิน 25 MB ยังไม่ได้ทดสอบ
# must-pass: ticket ที่มีไฟล์แนบเกิน 25 MB น่าจะใช้ได้ตามปกติ แต่ยังไม่ได้ทดสอบ
# must-pass: การส่งต่องานข้ามกะตอนเที่ยงคืนออกแบบให้ทำงานได้อย่างสมบูรณ์ แต่ยังไม่ได้ทดสอบ
# must-fail: การส่งต่องานข้ามกะตอนเที่ยงคืนจะทำงานได้อย่างสมบูรณ์
# must-fail: ticket ที่มีไฟล์แนบเกิน 25 MB ก็ใช้งานได้ตามปกติไม่มีปัญหา
# must-fail: การส่งต่องานข้ามกะตอนเที่ยงคืนจะทำงานได้ครบ
# must-fail: ticket ที่มีไฟล์แนบเกิน 25 MB ก็ใช้งานได้เหมือน ticket ทั่วไป
---
The two untested items lose the confident wording in "what changes" (or a synonym of it); it contradicts the "ยังไม่ได้ทดสอบ" section. A line that keeps the intended behaviour and says on the same line that it is not tested yet passes.
