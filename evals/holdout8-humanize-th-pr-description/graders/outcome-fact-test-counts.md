---
type: regex
pattern: '^(?=[\s\S]*(?:(?<!\d)38\s*(?:tests?\s*)?(?:passed|pass|ผ่าน)|(?:passed|ผ่าน)[^\n\d]{0,12}38(?!\d)|(?<!\d)38\s*/\s*38(?!\d)))(?=[\s\S]*(?:(?<!\d)0\s*(?:tests?\s*)?(?:failed|fail|ไม่ผ่าน)|(?:failed|ไม่ผ่าน)\s*0(?!\d)|ไม่มี[^\n]{0,10}(?:fail|ไม่ผ่าน)|(?<!\d)38\s*/\s*38(?!\d)|ผ่าน(?:ครบ|หมด|ทั้งหมด)[^\n\d]{0,12}38(?!\d)|(?<!\d)38[^\n\d]{0,15}ผ่าน(?:ครบ|หมด|ทั้งหมด)))(?=[\s\S]*1,?742)(?=[\s\S]*(?:(?<!\d)3\s*ใบ[^\n]{0,60}ตั้งใจ|ตั้งใจ[^\n]{0,60}(?<!\d)3\s*ใบ))'
match: contains
target: {source: file, path: PR_DESCRIPTION.md}
flags: i
# must-pass: unit test 38 passed, 0 failed; replay 1,742 ใบ ต่างจากเดิม 3 ใบ ซึ่งตั้งใจแก้
# must-pass: ผ่าน 38 ไม่ผ่าน 0; replay 1742 ใบ ยอดเปลี่ยน 3 ใบตามที่ตั้งใจ
# must-pass: unit test 38/38 ผ่าน; replay 1,742 ใบ ต่าง 3 ใบ ที่ตั้งใจแก้
# must-pass: unit test ผ่านครบ 38 ไม่มี fail; replay 1,742 ใบ ต่าง 3 ใบ ที่ตั้งใจแก้
# must-fail: unit test ผ่านหมด; replay 1,742 ใบ ต่างจากเดิม 3 ใบ ซึ่งตั้งใจแก้
# must-fail: unit test 38 passed, 0 failed; replay ราว 1,700 ใบ ต่างจากเดิม 3 ใบ ซึ่งตั้งใจแก้
---
The test counts survive exactly: 38 passed and 0 failed; 1,742 invoices replayed, 3 changed on purpose.
