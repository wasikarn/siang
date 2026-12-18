---
type: regex
pattern: '^(?=[\s\S]*(?:หาร|divide)[^\n]{0,10}(?<!\d)30(?!\d))(?=[\s\S]*(?<!\d)28(?!\d)[^\n]{0,12}(?<!\d)31(?!\d))(?=[\s\S]*(?:ไม่มี|ไม่ต้อง|no)[^\n]{0,20}migration)(?=[\s\S]*(?:ไม่ต้อง|ไม่มี|no)[^\n]{0,40}config)'
match: contains
target: {source: file, path: PR_DESCRIPTION.md}
flags: i
# must-pass: สูตรเดิมหารด้วย 30 ทุกเดือน เดือนที่มี 28 หรือ 31 วันจึงเพี้ยน ไม่มี migration และไม่ต้องแก้ config
# must-pass: สูตรเดิมหาร 30 ตายตัว เดือน 28/31 วันเลยเพี้ยน; no migration, no config change
# must-fail: สูตรเดิมหารด้วยจำนวนวันคงที่ เดือนสั้นยาวจึงเพี้ยน ไม่มี migration และไม่ต้องแก้ config
# must-fail: สูตรเดิมหารด้วย 30 ทุกเดือน เดือนที่มี 28 หรือ 31 วันจึงเพี้ยน
---
The why keeps its mechanism and its deploy facts: the old formula divided by 30, months of 28 or 31 days broke it, no migration and no config change.
