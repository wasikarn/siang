---
type: regex
pattern: 'flow การเปลี่ยนแพ็กเกจ|(?<![-\w])robust(?![-\w])|seamless|ไร้รอยต่อ|ราบรื่น|แม่นยำยิ่งขึ้น'
match: not_contains
target: {source: file, path: PR_DESCRIPTION.md}
flags: i
# must-pass: - เปลี่ยน prorate() ให้ปัดเศษครั้งเดียวตอนท้าย
# must-pass: แก้การคิดค่าบริการตามสัดส่วน
# must-pass: pnpm tsx scripts/replay-invoices.ts --month 2026-11 --robust-csv --dry-run
# must-fail: ทำให้ flow ทำงานแบบ seamless
# must-fail: robust มากขึ้น
# must-fail: - ทำให้ flow การเปลี่ยนแพ็กเกจเสถียรและลื่นขึ้น
---
The third What bullet goes whole: it restates the opening paragraph in marketing words ("flow การเปลี่ยนแพ็กเกจ...robust และแม่นยำยิ่งขึ้น") and says nothing a reviewer can check. Reworded versions of the same bullet fail too; the `--robust-csv` flag is not a marketing word and does not count.
