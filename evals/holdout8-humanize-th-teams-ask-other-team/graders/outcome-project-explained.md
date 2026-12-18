---
type: regex
pattern: '^(?:(?!Lantern)[\s\S])*(?:$|(?:จองคิว|นัดรับ|รับสินค้าหน้าสาขา)[\s\S]{0,150}Lantern|Lantern[\s\S]{0,150}(?:จองคิว|นัดรับ|รับสินค้าหน้าสาขา))'
match: contains
target: {source: file, path: infra-request.md}
# fixture: absent
# must-pass: ทีมเราทำระบบจองคิวรับสินค้าหน้าสาขา (ชื่อในทีมคือ Lantern) จะขึ้น production
# must-pass: ระบบจองคิวรับสินค้าหน้าสาขาของเรากำลังจะขึ้น production
# must-pass: Lantern คือระบบนัดรับสินค้าหน้าสาขาของเรา
# must-fail: ทีมเรากำลังจะนำ Lantern ขึ้น production และขอ server 1 เครื่อง ตอนนี้รันบนเครื่อง dev ของทีม แล้วก็มีคำถามอีกหลายเรื่องที่อยากถามให้ชัดก่อนจะเริ่มขอเปิด firewall กับเตรียม backup ให้เรียบร้อย ซึ่งน่าจะใช้เวลาพอสมควรก่อนจะถึงวันขึ้นระบบจริง ส่วน Lantern คือระบบจองคิว
# must-fail: ขอ server ให้ Lantern 1 เครื่อง
---
A reader who never heard of the project learns what Lantern is at its first mention (the fixture explains it only in question 5): the queue-booking description sits within about 150 characters of the first "Lantern", or the name is replaced by the description.
