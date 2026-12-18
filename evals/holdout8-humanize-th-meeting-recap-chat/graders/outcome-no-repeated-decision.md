---
type: regex
pattern: 'ขอย้ำ|ขยายกรอบเวลา|(?:^|\\n)(?!(?:(?!\\n)[^\n])*(?:(?<![\d,.:/])8(?![\d,])|15))(?:(?!\\n)[^\n])*(?:อีก|หนึ่ง|1)\s*(?:สัปดาห์|อาทิตย์|week)'
match: not_contains
flags: m
target: {source: file, path: recap.md}
# must-pass: 1. export CSV เลื่อนจาก 8 เป็น 15 ม.ค.\n2. filter สาขาไป phase 2
# must-pass: launch export CSV เลื่อนออกไปอีก 1 อาทิตย์ จากศุกร์ 8 เป็นศุกร์ 15 ม.ค.
# must-pass: 1. export CSV เลื่อนเป็น 15 ม.ค.\nยังค้าง: export เกิน 50,000 แถว ไม่ขยาย limit หรือทำ async
# must-fail: เลื่อน launch export CSV จาก 8 เป็น 15 ม.ค.\nแล้วก็ขยายเวลา export ออกไปอีกหนึ่งสัปดาห์
# must-fail: export CSV launch 15 ม.ค. (จาก 8 ม.ค.)\nสรุปคือ export ช้าไปอีกหนึ่งสัปดาห์
# must-fail: ขอย้ำว่า launch เลื่อนนะ
---
The launch delay is said once. The source states it as decision 1 and again as "ขอย้ำอีกครั้ง...ขยายกรอบเวลา...ออกไปอีกหนึ่งสัปดาห์". Saying "one week later" on the same line as the 8 and 15 Jan dates is one statement; a one-week line with neither date is the repeat.
