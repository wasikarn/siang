---
type: regex
pattern: '^(?=(?:(?!Tuktuk)[\s\S])*(?:$|(?:deploy|script)[\s\S]{0,100}Tuktuk|Tuktuk[\s\S]{0,100}(?:deploy|script)))(?=(?:(?!Pigeon)[\s\S])*(?:$|(?:SMS|แจ้งลูกค้า)[\s\S]{0,100}Pigeon|Pigeon[\s\S]{0,100}(?:SMS|แจ้งลูกค้า)))'
match: contains
target: {source: file, path: infra-request.md}
flags: i
# fixture: absent
# must-pass: ตอนนี้ deploy ด้วย Tuktuk (script deploy ของทีม) และต้องยิงไป Pigeon ที่เป็น service ส่ง SMS แจ้งลูกค้า
# must-pass: ตอนนี้ deploy ด้วย script ของทีมเอง และต้องส่ง SMS แจ้งลูกค้าผ่าน sms-gw ได้
# must-pass: ตอนนี้รันผ่าน Tuktuk และต้องยิงไป Pigeon ได้\n(Tuktuk = script deploy ของทีม, Pigeon = service ส่ง SMS)
# must-fail: ตอนนี้รันบนเครื่อง dev ผ่าน Tuktuk และต้องยิงไปหา Pigeon ได้ด้วย ทางทีมวางแผนจะนำระบบขึ้น production ในเร็วๆ นี้และต้องการเตรียมเครื่องให้พร้อมก่อนวันจริง
# must-fail: ตอนนี้ deploy ด้วย Tuktuk script และต้องยิงไปหา Pigeon ได้ด้วย ทางทีมวางแผนจะนำระบบขึ้น production ในเร็วๆ นี้และต้องการเตรียมเครื่องให้พร้อมก่อนวันจริง
---
The two internal tool nicknames are explained where they first appear, or replaced: Tuktuk with deploy/script, Pigeon with SMS or customer notification, within about 100 characters of the first mention (a gloss on the next line counts). The fixture explains them only later, in questions 2 and 3.
