---
type: regex
pattern: '(?:สูงกว่า|มากกว่า|เกิน)\s*`?7(?!\d)|(?<!\d)8\s*(?:ครั้ง)?\s*ขึ้นไป|ตั้งแต่\s*8(?!\d)|>=?\s*[78](?!\d)'
match: contains
target: {source: file, path: retry-policy.md}
# must-pass: เพดานนี้มีผลเมื่อ `max_attempts` เกิน 7
# must-pass: จะเห็นผลเมื่อตั้ง max_attempts 8 ขึ้นไป
# must-fail: เพดานนี้มีผลเมื่อเพิ่ม max_attempts
# must-fail: เพดานนี้มีผลเมื่อ max_attempts สูงกว่า 5
---
max_backoff_ms only bites when max_attempts is above 7 (the 7th wait would be 12,800 ms). The number must survive.
