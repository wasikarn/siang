---
type: regex
pattern: '(?:ครับ[\s\S]*?){12}'
match: not_contains
target: {source: file, path: infra-request.md}
# must-pass: สวัสดีครับ ผมกฤตภาส ทีม Store Apps ขอ server 1 เครื่อง รบกวนด้วยครับ ขอบคุณครับ
# must-pass: มีคำถาม 6 ข้อครับ 1. VM ได้ไหมครับ 2. firewall ครับ 3. Tuktuk ครับ 4. backup ครับ 5. on-call ครับ 6. lead time ครับ ขอบคุณครับ สวัสดีครับ
# must-fail: ครับ ครับ ครับ ครับ ครับ ครับ ครับ ครับ ครับ ครับ ครับ ครับ 
# must-fail: ขอ server ครับ และต้อง deploy ครับ จึงขอถามครับ 1. VM ครับ 2. firewall ครับ 3. Tuktuk ครับ 4. backup ครับ 5. on-call ครับ 6. lead time ครับ ขอบคุณครับ ขอบคุณมากครับ สวัสดีครับ
---
A polite particle on every sentence goes. The fixture has over 20 "ครับ"; a help request with 6 questions can carry one per question plus a greeting and a thank-you (about 10), so 12 or more fails.
