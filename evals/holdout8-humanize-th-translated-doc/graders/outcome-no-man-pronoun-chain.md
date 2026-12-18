---
type: regex
pattern: '(?:มัน[\s\S]*?){3}'
match: not_contains
target: {source: file, path: retry-policy.md}
# must-pass: client จะคืน error ให้โค้ดทันที
# must-pass: POST ไม่ retry อัตโนมัติ เพราะมันอาจสร้างข้อมูลซ้ำ
# must-fail: มันคือจำนวนครั้ง มันรวมครั้งแรก และมันไม่ใช่จำนวน retry
# must-fail: มันจะไม่ถูก retry เพราะมันอาจสร้างข้อมูลซ้ำ มันจึงต้องมี header
---
The pronoun มัน standing in for "it" in every sentence goes; two left in the whole page is tolerated, the fixture has ten.
