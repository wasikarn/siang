---
type: regex
pattern: '^(?=[\s\S]*(?<!\d)41\s*นาที)(?=[\s\S]*1,?206)(?=[\s\S]*INC-5803)(?=[\s\S]*LED-412)(?=[\s\S]*LED-413)(?=[\s\S]*(?<![\d,])10,?000(?!\d))(?=[\s\S]*(?:worker[^\n]{0,20}(?<![\d.:])12(?![\d:.])|(?<![\d.:])12(?![\d:.])\s*(?:ตัว\s*)?worker))(?=[\s\S]*#pay-alerts)(?=[\s\S]*idempotency)'
match: contains
target: {source: file, path: incident-note.md}
# must-pass: INC-5803 webhook ช้าสูงสุด 41 นาที ร้านค้า 1,206 ราย alert เข้า #pay-alerts เช็ก idempotency key; alert lag เกิน 10000 (LED-412) ลด worker เหลือ 12 (LED-413)
# must-pass: INC-5803: ช้าสุด 41 นาที กระทบ 1206 ราย #pay-alerts idempotency key, lag > 10,000 LED-412, ลดเหลือ 12 worker LED-413
# must-fail: INC-5803 webhook ช้าเกือบชั่วโมง ร้านค้า 1,206 ราย alert เข้า #pay-alerts เช็ก idempotency key; alert lag เกิน 10000 (LED-412) ลด worker เหลือ 12 (LED-413)
# must-fail: INC-5803 webhook ช้าสูงสุด 41 นาที ร้านค้ากว่าพันราย alert เข้า #pay-alerts เช็ก idempotency key; alert lag เกิน 10000 (LED-412) ลด worker (LED-413)
---
Impact, ids and actions survive: 41 minutes, 1,206 merchants, INC-5803, #pay-alerts, the idempotency-key ask, lag alert at 10000 (LED-412), workers down to 12 (LED-413).
