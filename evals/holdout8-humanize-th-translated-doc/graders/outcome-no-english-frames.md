---
type: regex
pattern: 'มัน(?:จะ)?เป็น[^\n]{0,30}?ที่จะ|ทำการ|การมีผล|ได้รับการ'
match: not_contains
target: {source: file, path: retry-policy.md}
# must-pass: ต้องรู้ก่อนว่า client ไม่ได้ retry ทุก request
# must-pass: ปิด retry ทั้งหมดได้ด้วย `max_attempts: 1`
# must-fail: มันเป็นเรื่องสำคัญที่จะเข้าใจว่า client ไม่ได้ retry ทุก request
# must-fail: client จะไม่ทำการ retry ทุก request
# must-fail: ซึ่งการมีผลของค่านี้จะเกิดขึ้นเมื่อ
# must-fail: ถ้าต้องการให้ POST ได้รับการ retry
---
Frames carried over from English go: "it is X to Y" ("มันเป็นเรื่องสำคัญที่จะ", "มันเป็นไปได้ที่จะ", "มันจะเป็นประโยชน์ที่จะ") and nominal frames ("ทำการ retry", "การมีผลของค่านี้", "ได้รับการ retry").
