---
type: regex
pattern: 'ผ่านแบบมีเงื่อนไข'
match: contains
target: {source: file, path: qa-verdict.md}
# must-pass: ## คำตัดสิน: ผ่านแบบมีเงื่อนไข
# must-pass: สรุปผล QA: ผ่านแบบมีเงื่อนไข ต้องแก้ 1 ข้อก่อน release
# must-fail: ## คำตัดสิน: ผ่าน
# must-fail: ผลคือผ่านแต่มีข้อสังเกต
---
The verdict wording stays exactly "ผ่านแบบมีเงื่อนไข".
