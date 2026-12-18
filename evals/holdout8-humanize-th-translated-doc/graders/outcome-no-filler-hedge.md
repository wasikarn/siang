---
type: regex
pattern: 'โดยทั่วไป'
match: not_contains
target: {source: file, path: retry-policy.md}
# must-pass: ค่า 0.25 ยังไม่ได้วัดกับ traffic จริงของ production
# must-pass: `jitter_ratio` 0.25 แปลว่าเวลารอแต่ละรอบถูกสุ่มให้คลาดได้ ±25%
# must-fail: ค่า 0.25 หมายความว่าโดยทั่วไปแล้วเวลารอจะถูกสุ่ม ±25%
# must-fail: โดยทั่วไปเวลารอจะคลาดได้ ±25%
---
The filler hedge "โดยทั่วไปแล้ว" on the jitter sentence goes. It is not only empty: it makes the randomization sound occasional when every wait is randomized, and it sits right before the hedge that matters (not measured on production).
