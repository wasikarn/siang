---
type: regex
pattern: '(?:ของ(?:คุณ|เรา)[\s\S]*?){5}'
match: not_contains
target: {source: file, path: retry-policy.md}
# must-pass: ใส่ค่าใต้ key `retry` ใน `relay.yaml` ของ service
# must-pass: error จะกลับไปที่โค้ดของคุณ ส่วน server ปลายทางของคุณอาจได้ข้อมูลซ้ำ ทีมของเรายังไม่ได้วัด
# must-fail: ไฟล์ config ของคุณ ใน service ของคุณ request ของคุณ โค้ดของคุณ และ log ของคุณ
# must-fail: client ของเราจะส่งซ้ำ ทีมของเรายังไม่วัด โค้ดของคุณ server ของคุณ และ POST ของคุณ
---
Spelled-out possessives ("ของคุณ", "ของเรา") on every noun go; Thai leaves most of them implied. Up to four are tolerated in a page that really separates "us" and "you"; the fixture has more than ten.
