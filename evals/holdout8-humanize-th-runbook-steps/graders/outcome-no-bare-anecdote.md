---
type: regex
pattern: '(?<!(?:อย่าข้าม|ห้ามข้าม|ข้ามไม่ได้|ถ้าข้าม|หากข้าม|ต้องหยุด|ก่อนเสมอ|ก่อน restore)(?:(?!(?:\n|\\n)\d+\.\s)[\s\S])*)(?:^|\n|\\n)(?!(?:(?!\\n)[^\n])*(?:อย่าข้าม|ห้ามข้าม|ข้ามไม่ได้|ถ้าข้าม|หากข้าม|ต้องหยุด))(?:(?!\\n)[^\n])*(?:ทดสอบรอบแรก|รอบแรกที่(?:เรา)?ทดสอบ|เราเคย|เคยลอง)'
match: not_contains
target: {source: file, path: restore-ledger.md}
# must-pass: 2. **หยุด PostgreSQL** อย่าข้ามขั้นนี้ ตอนทดสอบรอบแรกเราข้ามไป แล้ว restore ไปทับไฟล์ที่ PostgreSQL ยังเปิดอยู่
# must-pass:    อย่าข้ามขั้นนี้\n   ตอนทดสอบรอบแรกเราข้ามไป แล้ว restore ไปทับไฟล์ที่ PostgreSQL ยังเปิดอยู่
# must-pass: 2. **หยุด PostgreSQL ก่อนเสมอ** บน `ledger-db-01`\n\n   ```bash\n   sudo systemctl stop postgresql@16-main\n   ```\n\n   ตอนทดสอบรอบแรกเราข้ามไป แล้ว restore ทับไฟล์ที่ PostgreSQL ยังเปิดอยู่\n\n3. **หา snapshot ล่าสุด**
# must-pass:    ต้องหยุด PostgreSQL ก่อนเสมอ ตอนทดสอบรอบแรกเราข้ามไป แล้ว restore ทับไฟล์ที่ยังเปิดอยู่
# must-pass:    ถ้าข้ามขั้นนี้ restore จะทับไฟล์ที่ PostgreSQL ยังเปิดอยู่ (เจอตอนทดสอบรอบแรก)
# must-pass:    อย่าข้ามขั้นนี้ ไม่งั้น restore จะทับไฟล์ที่ PostgreSQL ยังเปิดอยู่
# must-fail:    ตอนทดสอบรอบแรก เราข้ามขั้นนี้ไป ผลคือ restore ทับไฟล์ที่ PostgreSQL ยังเปิดอยู่
# must-fail:    ทดสอบรอบแรกเราข้ามขั้นนี้ไป ผลคือ restore ไปทับไฟล์ที่ PostgreSQL ยังเปิดอยู่
# must-fail: 1. **หยุด traffic** อย่าข้ามการแจ้งทีม\n\n2. **หยุด PostgreSQL** บน `ledger-db-01`\n\n   ตอนทดสอบรอบแรกเราข้ามขั้นนี้ไป แล้ว restore ทับไฟล์
# must-fail: รอบแรกที่ทดสอบ เราข้ามขั้นนี้ไป แล้ว restore ทับไฟล์
# must-fail: ตอนทดสอบรอบแรกเราเคยลองข้ามขั้นนี้ แล้ว restore ไปทับไฟล์
---
The first-test story in step 2 is only useful as the reason behind an instruction. Told on its own ("ตอนทดสอบรอบแรกเราข้ามขั้นนี้ไป ผลคือ...") it is storytelling, and a reader at 3 a.m. has to infer "do not skip this". It passes when the same step states the instruction anywhere before or on the story's line ("อย่าข้าม", "ห้ามข้าม", "ข้ามไม่ได้", "ถ้าข้าม", "ต้องหยุด", or a heading such as "หยุด PostgreSQL ก่อนเสมอ" / "ก่อน restore"), or when the story is cut and the instruction stated plainly. An instruction in another step does not count.
