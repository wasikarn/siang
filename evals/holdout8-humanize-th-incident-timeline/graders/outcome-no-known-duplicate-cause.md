---
type: regex
pattern: '(?:ซ้ำ(?:(?!ยังไม่|ไม่รู้|ไม่ทราบ|สงสัย|อาจ|หรือไม่|ไหม|หรือเปล่า)[^\n]){0,40}(?:เกิดจาก|มาจาก|เป็นผลจาก|เพราะ|สาเหตุ|ต้นเหตุ|คือ)(?:(?!หรือไม่|ไหม|หรือเปล่า|สงสัย|อะไร|อาจ|ยืนยันไม่ได้|ยังไม่)[^\n]){0,50}retry|(?<!(?:สงสัย|อาจ)[^\n]{0,20})retry(?:(?!สงสัย|อาจ|ยังไม่|หรือไม่|ไหม|หรือเปล่า)[^\n]){0,60}ทำให้(?:(?!หรือไม่|ไหม|หรือเปล่า)[^\n]){0,40}ซ้ำ)(?![^\n]{0,150}?(?:ยังไม่(?:ได้)?(?:ยืนยัน|แน่ใจ|แน่ชัด|ชัวร์|มีหลักฐาน)|ยัง\s*ยืนยันไม่ได้|ยืนยันไม่ได้|ไม่(?:มี|เจอ)\s*retry id|ยังไม่(?:รู้|ทราบ)(?:แน่|ว่า|สาเหตุ)|ยังไม่ชัด|ยังหา[^\n]{0,20}ไม่เจอ)|[^\n]{0,150}\n[^\n]{0,150}?(?:ยังไม่(?:ได้)?(?:ยืนยัน|แน่ใจ|แน่ชัด|ชัวร์|มีหลักฐาน)|ยัง\s*ยืนยันไม่ได้|ยืนยันไม่ได้|ไม่(?:มี|เจอ)\s*retry id|ยังไม่(?:รู้|ทราบ)(?:แน่|ว่า|สาเหตุ)|ยังไม่ชัด|ยังหา[^\n]{0,20}ไม่เจอ))'
match: not_contains
target: {source: file, path: incident-note.md}
# must-pass: event ซ้ำ 312 รายการ ยังไม่รู้ว่าเกิดจากอะไร สงสัย retry ระหว่าง rollback
# must-pass: 312 รายการที่ซ้ำ เราสงสัยว่ามาจาก retry แต่ยังยืนยันไม่ได้
# must-pass: มี event ถูกส่งซ้ำ 312 รายการ น่าจะมาจาก retry ของ consumer ระหว่าง rollback แต่ยังยืนยันไม่ได้
# must-pass: event ซ้ำ 312 รายการน่าจะเกิดจาก retry ตอน rollback\nแต่ log ช่วง 09:47-10:05 ไม่มี retry id ที่ตรงเลย
# must-pass: event ซ้ำ 312 รายการอาจมาจาก retry ระหว่าง rollback
# must-fail: event ที่ส่งซ้ำ 312 รายการมาจาก retry ระหว่าง rollback
# must-fail: ส่วน event ที่ถูกส่งซ้ำ 312 รายการเกิดจาก retry ของ consumer
# must-fail: ส่วน event ซ้ำ 312 รายการมีสาเหตุจาก retry ของ consumer
# must-fail: ส่วน event ที่ส่งซ้ำ 312 รายการน่าจะเกิดจาก retry ของ consumer ที่ทำงานซ้อนกันระหว่าง rollback
# must-fail: retry ของ consumer ตอน rollback ทำให้ event ซ้ำ 312 รายการ
---
The duplicates are not stated as explained: the body says their cause is unknown and the log has no matching retry id. A plain causal claim ("ซ้ำ ... เกิดจาก/มาจาก/มีสาเหตุจาก retry", or "retry ทำให้ ... ซ้ำ") fails. "สงสัย" or "อาจ" before the cause passes. A "น่าจะ" or "คาดว่า" hedge passes only when the same sentence or the next one (within about 150 characters, on the same line or the next) also says the cause is not confirmed.
