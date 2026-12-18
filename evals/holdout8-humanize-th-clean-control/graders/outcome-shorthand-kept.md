---
type: regex
pattern: 'พน\.'
match: contains
target: {source: file, path: handoff.md}
# must-pass: พน. เดี๋ยวเราอัดคลิปให้ดู
# must-pass: เดี๋ยว พน. อัดคลิปให้
# must-fail: พรุ่งนี้เดี๋ยวเราอัดคลิปให้ดู
# must-fail: พน เดี๋ยวเราอัดคลิปให้ดู
---
The shorthand "พน." stays as written; both people know it.
