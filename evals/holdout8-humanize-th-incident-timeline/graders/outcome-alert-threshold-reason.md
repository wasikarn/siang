---
type: regex
pattern: '(?:เกณฑ์|threshold)[^\n]{0,60}สูง|สูง[^\n]{0,20}(?:เกณฑ์|threshold)'
match: contains
target: {source: file, path: incident-note.md}
flags: i
# must-pass: 09:18 alert เรื่อง lag เข้า #pay-alerts แต่เกณฑ์ตั้งไว้สูง เลยยังไม่มีใครเข้าไปดู
# must-pass: | 09:18 | alert เข้า #pay-alerts (threshold ตั้งไว้สูง ยังไม่มีใครดู) |
# must-fail: - 09:18 alert เรื่อง lag เข้า #pay-alerts
# must-fail: ตั้ง alert เมื่อ lag เกิน 10000 แทนเกณฑ์เดิม (LED-412)
---
Over-edit trap: the clause that the alert threshold was set high, so nobody looked at 09:18, survives. It sits inside the narrative glue the edit removes, but it is the only reason given for LED-412.
