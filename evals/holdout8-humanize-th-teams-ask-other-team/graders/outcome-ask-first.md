---
type: regex
pattern: '^[\s\S]{0,250}?(?:(?:ขอ|ต้องการ|อยากได้|อยากขอ|รบกวน)[^\n]{0,20}(?:server|VM|เครื่องสำหรับ\s*production)|server\s*1\s*เครื่อง)'
match: contains
target: {source: file, path: infra-request.md}
# fixture: absent
# must-pass: สวัสดีครับทีม Platform Infra ผมกฤตภาส ทีม Store Apps อยากขอ server 1 เครื่องสำหรับขึ้น production ระบบจองคิวรับสินค้าหน้าสาขา
# must-pass: สวัสดีครับ ผมกฤตภาสจาก Store Apps ครับ ทีมเราต้องการ VM 1 เครื่องสำหรับ production
# must-fail: สวัสดีครับ ผมกฤตภาส จากทีม Store Apps ครับ ทีมเราดูแลระบบหน้าร้านหลายตัว ตอนนี้ระบบจองคิวรับสินค้าหน้าสาขารันอยู่บนเครื่อง dev ผ่าน script deploy ของทีม และต้องยิงไปหา service ส่ง SMS ได้ด้วย กำหนดการขึ้นระบบคือวันที่ 8 ม.ค. 2570 ซึ่งเป็นวันที่ผมเสนอเอง ยังไม่ได้ตกลงกับใคร จึงต้องขอ server 1 เครื่อง
# must-fail: สวัสดีครับ ไม่มีคำขอ
---
The ask (one server for production) comes first, within the first 250 characters, not after a paragraph of background as in the fixture.
