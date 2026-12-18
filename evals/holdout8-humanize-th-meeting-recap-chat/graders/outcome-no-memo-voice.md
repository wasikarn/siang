---
type: regex
pattern: 'เรียน\s*ทุก|ดิฉัน|ทุกท่าน|มีมติ|เห็นพ้อง|ขอสรุปประเด็น|ดังนี้|(?:^|\\n)\s*(?:มติที่ประชุม|ข้อตกลงของที่ประชุม|ประเด็นที่ยังค้าง(?:อยู่)?)\s*:?\s*(?:$|\\n)'
match: not_contains
flags: m
target: {source: file, path: recap.md}
# must-pass: สรุป sync Payout บ่ายนี้นะ ตกลงกันได้ 4 เรื่อง:
# must-pass: จดจาก sync เมื่อบ่ายค่ะ\nยังค้าง: export เกิน 50,000 แถว
# must-fail: สวัสดีค่ะทุกท่าน
# must-fail: ที่ประชุมมีมติเลื่อน launch
# must-fail: ขอสรุปประเด็นสำคัญจาก sync บ่ายนี้ ดังนี้ค่ะ
# must-fail: ข้อตกลงของที่ประชุม\n1. เลื่อน launch
---
The memo register goes from a peer group chat: "ทุกท่าน", "ที่ประชุมมีมติ", "เห็นพ้อง", the "สรุปประเด็น...ดังนี้" opener, and memo section titles kept as bare lines after the `##` is stripped.
