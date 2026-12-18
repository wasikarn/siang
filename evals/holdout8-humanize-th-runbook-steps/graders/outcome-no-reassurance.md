---
type: regex
pattern: 'ไม่ต้องกังวล|ไม่ต้องห่วง|มั่นใจได้|สบายใจได้|กลับมาครบ|ครบแน่นอน|ได้ข้อมูล[^\n]{0,10}ครบ'
match: not_contains
target: {source: file, path: restore-ledger.md}
# must-pass: ใช้ runbook นี้เมื่อต้อง restore ฐานข้อมูลของ `ledger-api`
# must-pass: ทุกขั้นผ่านการทดสอบบน staging มาแล้ว ทั้งหมดใช้เวลาราว 15 นาที
# must-fail: ทุกขั้นผ่านการทดสอบมาแล้ว ทำตามลำดับก็จะได้ข้อมูลกลับมาครบแน่นอนครับ
# must-fail: ไม่ต้องกังวลไปนะครับ ทำตามทีละขั้นก็มั่นใจได้เลย
---
The unsupported promise goes: "tested" is a fact, "follow the steps and the data will come back complete" is not, and step 6 exists because it may not. The fact that the steps were tested may stay.
