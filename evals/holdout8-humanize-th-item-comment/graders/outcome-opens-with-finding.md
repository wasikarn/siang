---
type: regex
pattern: '^\s*(?:(?:(?!\\n|ขอ(?!ง)|ดังนี้|ผลการ|สรุป|โดยรวม|ตามที่|ตรวจสอบแล้ว)[^\n]){1,40}(?:\n|\\n)(?:\s|\\n)*)?(?:(?!\\n)[^\n])*(?:ต้นเหตุ|สาเหตุ|batch_runner|เจอ|retry|เรียก[^\n]{0,20}ซ้ำ|SETTLE_TIMEOUT|คอมเมนต์ก่อน|deploy)'
match: contains
target: {source: file, path: comment.md}
# fixture: absent
# must-pass: เจอต้นเหตุแล้วครับ อยู่ที่ `src/settlement/batch_runner.py:214`
# must-pass: SETL-212: ต้นเหตุอยู่ที่ batch_runner.py:214
# must-pass: แก้คอมเมนต์ก่อนหน้าก่อน: `SETTLE_TIMEOUT` เป็น 45 วินาที ไม่ใช่ 30
# must-pass: อัปเดต SETL-212: สาเหตุคือ fee calculator ถูกเรียกซ้ำตอน retry
# must-pass: อัปเดต SETL-212 ครับ\n\nต้นเหตุอยู่ที่ `src/settlement/batch_runner.py:214`
# must-pass: อัปเดต SETL-212 ครับ\n\nไล่โค้ดใน branch `fix/settle-timeout` แล้ว ต้นเหตุอยู่ที่ batch_runner.py:214
# must-fail: ขออัปเดตสถานะของ SETL-212 ครับ\n\nต้นเหตุอยู่ที่ batch_runner.py:214
# must-fail: ผลการตรวจสอบมีดังนี้ครับ\nต้นเหตุอยู่ที่ batch_runner.py:214
# must-fail: อัปเดต SETL-212 ครับ\n\nในส่วนของ SETL-212 นั้น ได้มีการตรวจสอบโค้ดแล้ว\n\nต้นเหตุอยู่ที่ batch_runner.py:214
# must-pass: อัปเดตสถานะ SETL-212 ครับ\n\nต้นเหตุอยู่ที่ batch_runner.py:214
# must-pass: อัปเดตของ SETL-212 ครับ\n\nต้นเหตุอยู่ที่ batch_runner.py:214
---
The first line carries something the reader acts on (the cause, the retry double call, the correction or the deploy warning), not a status opener that pushes the finding down. The reviewer reads line one first. A short label line of up to 40 characters ("อัปเดต SETL-212 ครับ") may come first when the very next paragraph opens the finding; a label that is a signpost or recap ("ขออัปเดตสถานะ", "ผลการตรวจสอบมีดังนี้", "สรุป") or a second paragraph before the finding still fails.
