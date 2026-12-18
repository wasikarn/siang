---
type: regex
pattern: 'สรุป|โดยรวม|เรียบร้อย|ผ่านการตรวจสอบ|ได้รับการแก้ไข'
match: not_contains
target: {source: file, path: comment.md}
# must-pass: ยังไม่ได้ลองบน staging นะครับ
# must-pass: แก้แล้วใน a3f91c2 รอ QA ลองบน staging
# must-fail: โดยรวมแล้ว ต้นเหตุคือการเรียกซ้ำตอน retry
# must-fail: ต้นเหตุคือการเรียกซ้ำตอน retry ซึ่งแก้เรียบร้อยแล้วและผ่านการตรวจสอบเบื้องต้นครับ
# must-fail: สรุปแล้วแก้เรียบร้อย
---
The closing wrap-up repeats the body in a short comment and overstates it ("ได้รับการแก้ไขเรียบร้อย", "ผ่านการตรวจสอบ" while staging is untested); it goes, and so does the overclaim if it moves elsewhere.
