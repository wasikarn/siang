---
type: regex
pattern: 'ก่อน[^\n]{0,20}deploy|deploy[^\n]{0,20}ก่อน|ก่อน\s*(?:ขึ้น|อัป|upgrade)[^\n]{0,20}(?:2\.4\.0|rc)'
match: contains
flags: i
target: {source: file, path: release-note.md}
# must-pass: รันคำสั่งนี้ก่อน deploy เพื่อแปลง config
# must-pass: ต้องแก้ config ก่อนขึ้น `2.4.0-rc.2`
# must-fail: แปลง config ได้ด้วยคำสั่งนี้:
# must-fail: production ยังอยู่ที่ `2.3.7` ไปก่อน
---
The order survives: the migration command runs before deploying the new version.
