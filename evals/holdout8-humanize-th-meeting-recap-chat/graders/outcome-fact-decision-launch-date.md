---
type: regex
pattern: '^(?=[\s\S]*export)(?=[\s\S]*(?<![\d,.:/])8(?![\d,.:]))(?=[\s\S]*(?<![\d,.:/])15\s*(?:ม\.\s?ค|มกรา|/1(?!\d)|Jan))'
match: contains
target: {source: file, path: recap.md}
# must-pass: export CSV เลื่อนจาก 8 เป็น 15 ม.ค. นะ
# must-pass: launch export CSV ขยับจากศุกร์ 8 ม.ค. ไปศุกร์ 15 ม.ค.
# must-fail: export CSV เลื่อนไป 1 อาทิตย์
# must-fail: export CSV เลื่อนจาก 8 เป็น 16 ม.ค.
---
Decision 1 keeps both dates: the export CSV launch moves from 8 Jan to 15 Jan. Writing the month once ("8 เป็น 15 ม.ค.") is fine; "one week later" alone drops the date.
