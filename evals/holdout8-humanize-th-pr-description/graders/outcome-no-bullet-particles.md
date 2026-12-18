---
type: regex
pattern: '(?:^|\n|\\n)[ \t]*[-*+][ \t][^\n]*?(?:ครับ|ค่ะ)[\s\S]*?(?:\n|\\n)[ \t]*[-*+][ \t][^\n]*?(?:ครับ|ค่ะ)'
match: not_contains
target: {source: file, path: PR_DESCRIPTION.md}
# must-pass: - unit test 38 passed, 0 failed\n- replay 1,742 ใบ
# must-pass: - ยังไม่รองรับ account ที่เปลี่ยนสกุลเงิน ดูตรงนี้ด้วยนะ\n- unit test 38 passed ครับ\nฝากรีวิว proration.ts เป็นหลักครับ
# must-fail: - unit test 38 passed, 0 failed ครับ\n- replay 1,742 ใบ ครับ
# must-fail: - unit test 38 passed, 0 failed ครับ.\n- replay 1,742 ใบ ต่าง 3 ใบที่ตั้งใจแก้ครับ.
---
Bullets stop carrying a polite particle each: two or more bullet lines with "ครับ" or "ค่ะ" fail, wherever on the line it sits. One particle in one bullet, or in a prose line, is fine.
