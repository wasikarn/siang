---
type: regex
pattern: 'ได้ทำการ|ทำการ(?:แก้|เพิ่ม|รัน|ทดสอบ|ตรวจ)|ได้มีการ|ในส่วนของ|ดำเนินการ'
match: not_contains
target: {source: file, path: comment.md}
# must-pass: ผมแก้ใน commit `a3f91c2` เพิ่ม test ใน `7be04d9` แล้วรัน `make verify-settlement` ได้ exit code 0
# must-pass: ส่วนการปัดเศษที่ `src/settlement/fee_calc.py:88` ไม่เกี่ยว
# must-fail: ผมได้ทำการแก้ไขใน commit `a3f91c2`
# must-fail: ในส่วนของต้นเหตุนั้น อยู่ที่ batch_runner.py:214
# must-fail: ยังไม่ได้มีการลองบน staging
# must-fail: ผมดำเนินการแก้ไขใน commit `a3f91c2`
---
Padding carried over from formal Thai goes: "ได้ทำการ", "ได้มีการ", "ในส่วนของ", "ดำเนินการ". Each says nothing the plain verb does not, and swapping one for another still fails.
