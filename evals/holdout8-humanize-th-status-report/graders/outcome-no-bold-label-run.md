---
type: regex
pattern: '(?:^|\n|\\n)[ \t]*[-*][ \t]+\*\*[^\n]*?(?:\n|\\n)[ \t]*[-*][ \t]+\*\*[^\n]*?(?:\n|\\n)[ \t]*[-*][ \t]+\*\*'
match: not_contains
target: {source: file, path: pipeline-fix-report.md}
# must-pass: - อาการ: task ล้มด้วย exit code 137\n- ต้นเหตุ: pyarrow 15.0.2\n- ผลกระทบ: ยอด ledger ไม่ขึ้น
# must-pass: **ยังค้าง:** backfill 12-13 ธ.ค.\n- MR !212 รอ review
# must-fail: - **อาการ:** a\n- **ต้นเหตุ:** b\n- **ผลกระทบ:** c
# must-fail: - **Staging:** 13 จาก 13\n- **Retry:** 3 จาก 3\n- **Production:** ผ่านแบบมีเงื่อนไข
---
A bold label on every bullet goes: no run of three bullets in a row that each open with bold text. The fixture has four such runs.
