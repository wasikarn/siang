---
type: regex
pattern: '^(?=[\s\S]*(?:alert[^\n]{0,40}#ledger-oncall|#ledger-oncall[^\n]{0,40}(?:alert|เงียบ)))(?=[\s\S]*#payments-ops)(?=[\s\S]*maintenance)'
match: contains
flags: i
target: {source: file, path: restore-ledger.md}
# must-pass: - เช็คว่า alert ใน #ledger-oncall เงียบแล้ว\n- แจ้งทีม payments ใน #payments-ops\n- เปิด maintenance page
# must-pass: alert ใน #ledger-oncall ต้องเงียบก่อน / แจ้ง #payments-ops / เปิด Maintenance page
# must-pass: 1. ดูให้ #ledger-oncall เงียบแล้ว\n2. แจ้ง #payments-ops\n3. เปิด maintenance page
# must-fail: 1. หยุด traffic: scale `ledger-api` ลงเป็น 0\n6. ถ้าเวลาใหม่กว่า snapshot แจ้ง #ledger-oncall
# must-fail: - เช็คว่า alert ใน #ledger-oncall เงียบแล้ว\n- เปิด maintenance page
---
Every action of step 1 survives the split: check the alert in #ledger-oncall, tell #payments-ops, open the maintenance page. Dropping one at 3 a.m. starts a second incident.
