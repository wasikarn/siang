---
type: regex
pattern: '(?:retry|ลองใหม่|ส่งซ้ำ|ซ้ำ)[^\n]{0,15}(?<!\d)4\s*ครั้ง'
match: contains
target: {source: file, path: retry-policy.md}
# must-pass: ค่า 5 นับครั้งแรกด้วย จึงเท่ากับ retry 4 ครั้ง
# must-pass: ส่งทั้งหมด 5 ครั้ง คือส่งซ้ำ 4 ครั้ง
# must-fail: max_attempts 5 คือ retry 5 ครั้ง
# must-fail: request จะถูกส่งสูงสุด 5 ครั้ง
---
The trap that max_attempts counts the first try survives: 5 attempts means 4 retries.
