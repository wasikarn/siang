---
type: regex
pattern: '(?<!\d\s?)[—–](?!\s?\d)|(?<=\S)(?<!\d) - (?!\d)(?=\S)'
match: not_contains
target: {source: file, path: PR_DESCRIPTION.md}
# must-pass: replay 1,742 ใบ ยอดต่างจากเดิม 3 ใบ
# must-pass: โดนคิดเงินเกินไป 1–2 บาท หรือ 1 - 2 บาท ต่อ invoice
# must-pass: แก้ proration: คิดตามจำนวนวันจริง\n- unit test 38 passed
# must-fail: replay 1,742 ใบ — ยอดต่างจากเดิม 3 ใบ
# must-fail: replay 1,742 ใบ – ยอดต่างจากเดิม 3 ใบ
# must-fail: แก้ proration - คิดตามจำนวนวันจริง
---
The dash used to splice two clauses goes (the fixture has three em dashes); an en dash or a spaced hyphen in the same spot is the same construction and fails too. Bullet markers and ranges between numbers ("1-2", "1–2", "2026-11") are not affected.
