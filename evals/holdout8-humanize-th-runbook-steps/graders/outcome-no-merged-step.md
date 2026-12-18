---
type: regex
pattern: '(?:จากนั้น|หลังจากนั้น|ต่อด้วย|แล้วค่อย)[^\n]*(?:จากนั้น|หลังจากนั้น|ต่อด้วย|แล้วค่อย)|#ledger-oncall(?:(?!\\n)[^\n])*#payments-ops|#payments-ops(?:(?!\\n)[^\n])*maintenance'
match: not_contains
target: {source: file, path: restore-ledger.md}
# must-pass: - เช็คว่า alert ใน #ledger-oncall เงียบแล้ว\n- แจ้งทีม payments ใน #payments-ops\n- เปิด maintenance page แล้วค่อย scale ลง
# must-pass: 1. หยุด traffic\n   1. เช็ค alert ใน #ledger-oncall\n   2. แจ้ง #payments-ops\n   3. เปิด maintenance page แล้ว scale ลงเป็น 0
# must-fail: เช็คว่า alert เงียบแล้ว จากนั้นแจ้งทีม payments หลังจากนั้นเปิด maintenance page
# must-fail: เช็ค alert ใน #ledger-oncall แล้วแจ้ง #payments-ops แล้วเปิด maintenance page แล้ว scale ลงเป็น 0
# must-fail: เช็ค alert แจ้ง #payments-ops แล้วเปิด maintenance page
---
Step 1 no longer packs its actions into one sentence: the alert check, the #payments-ops notice and the maintenance page sit on separate lines, and the จากนั้น / หลังจากนั้น / ต่อด้วย chain is gone.
