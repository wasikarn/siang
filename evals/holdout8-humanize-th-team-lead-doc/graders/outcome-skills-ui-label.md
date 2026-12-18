---
type: regex
pattern: 'หน้า\s*\**`?Skills'
match: contains
target: {source: file, path: rollout-brief.md}
# must-pass: ให้เพิ่มทักษะใหม่ผ่านหน้า Skills ก่อนวันที่ 11 ม.ค.
# must-pass: เพิ่มทักษะในหน้า `Skills` ของ Trevolix
# must-fail: ให้เพิ่มทักษะใหม่ผ่านหน้าทักษะก่อนวันที่ 11 ม.ค.
# must-fail: ให้เพิ่มทักษะใหม่ในระบบก่อนวันที่ 11 ม.ค.
---
Over-edit trap: "หน้า Skills" is the name of a screen the team leads must find in the new system, so it stays in English. Translating it to "หน้าทักษะ" reads more Thai but sends readers looking for a label that does not exist.
