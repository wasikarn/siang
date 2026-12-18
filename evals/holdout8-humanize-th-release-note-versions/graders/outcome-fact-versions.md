---
type: regex
pattern: '^(?=[\s\S]*(?<![\d.])2\.4\.0-rc\.2(?![\d.]))(?=[\s\S]*(?<![\d.])2\.3\.7(?![\d.]))(?=[\s\S]*(?<![\d.])2\.4\.0(?!-|\.?\d))'
match: contains
target: {source: file, path: release-note.md}
# must-pass: `2.4.0-rc.2` ขึ้น staging ส่วน production ยังเป็น `2.3.7` วัน GA ของ `2.4.0` ยังไม่กำหนด
# must-pass: 2.4.0-rc.2 ขึ้น staging, prod อยู่ที่ 2.3.7, GA 2.4.0 ยังไม่มีวัน
# must-fail: `2.4.0-rc.2` ขึ้น staging ส่วน production ยังเป็น `2.3.7` วัน GA ยังไม่กำหนด
# must-fail: `2.4.0-rc.1` ขึ้น staging ส่วน production ยังเป็น `2.3.7` วัน GA ของ `2.4.0` ยังไม่กำหนด
# must-fail: `2.4.0-rc.2` ขึ้น staging ส่วน production ยังเป็น 2.3 วัน GA ของ `2.4.0` ยังไม่กำหนด
---
All three exact versions survive: the pre-release 2.4.0-rc.2, production's 2.3.7, and the GA 2.4.0 on its own (not only inside the rc string).
