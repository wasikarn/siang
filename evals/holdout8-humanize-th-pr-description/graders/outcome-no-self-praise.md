---
type: regex
pattern: 'ภูมิใจ|สวยงาม|เรียบร้อยที่สุด|ยอดเยี่ยม|elegant|อย่างแท้จริง|ปะผุ|เสถียร|ในระยะยาว'
match: not_contains
target: {source: file, path: PR_DESCRIPTION.md}
flags: i
# must-pass: ฝากรีวิว proration.ts เป็นหลัก
# must-pass: test ใหม่อยู่ใน proration.test.ts
# must-fail: ภูมิใจกับ PR นี้มาก
# must-fail: เป็นการแก้ปัญหาที่สวยงาม
# must-fail: ถือเป็นการแก้ที่ต้นเหตุอย่างแท้จริง ไม่ใช่แค่ปะผุ
# must-fail: น่าจะช่วยให้ billing เสถียรขึ้นในระยะยาว
---
The closing self-assessment goes ("แก้ที่ต้นเหตุอย่างแท้จริง ไม่ใช่แค่ปะผุ", "มีความเสถียรมากขึ้นในระยะยาว"): the Why section already shows the cause, and the stability claim has no evidence.
