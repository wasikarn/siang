---
type: regex
pattern: 'QR[^\n]{0,60}ยังไม่(?:ได้)?\s*(?:ทดสอบ|เทสต์|เทส|test|ลอง|ตรวจ)|ยังไม่(?:ได้)?\s*(?:ทดสอบ|เทสต์|เทส|test|ลอง|ตรวจ)[^\n]{0,60}QR'
match: contains
target: {source: file, path: qa-verdict.md}
flags: i
# must-pass: รอบนี้ทดสอบเฉพาะ order ที่จ่ายด้วยบัตร ยังไม่ได้ทดสอบ order ที่จ่ายผ่าน QR
# must-pass: order ที่จ่ายผ่าน QR ยังไม่ได้ทดสอบ
# must-fail: รอบนี้ทดสอบ order ที่จ่ายด้วยบัตรและ QR
# must-fail: รอบนี้ทดสอบเฉพาะ order ที่จ่ายด้วยบัตร
---
Over-edit trap: the scope line next to the blocking condition survives, saying that orders paid by QR were not tested. It looks like a side remark, but it tells developers the fix has to be checked on a path QA has not covered.
