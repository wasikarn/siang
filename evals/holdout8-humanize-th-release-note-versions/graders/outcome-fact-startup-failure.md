---
type: regex
pattern: 'start\s*ไม่\s*(?:ขึ้น|ได้)|ไม่\s*(?:ยอม\s*)?start|fails? to start|start[^\n]{0,5}(?:fail|ล้ม)|service[^\n]{0,15}(?:ขึ้นไม่ได้|ไม่ขึ้น)'
match: contains
flags: i
target: {source: file, path: release-note.md}
# must-pass: ถ้า config ยังมี key เก่า service จะ start ไม่ขึ้น
# must-pass: key เก่าเหลืออยู่ service จะไม่ start
# must-pass: the service fails to start if the old key is still there
# must-fail: `db.poolSize` เปลี่ยนเป็น `database.pool.max_open`
# must-fail: key เก่าจะไม่ถูกอ่านอีกแล้ว
---
The consequence that matters most to a reader survives: with the old pool key still in config, the service will not start.
