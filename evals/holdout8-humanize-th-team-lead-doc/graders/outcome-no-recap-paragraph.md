---
type: regex
pattern: 'อย่างที่กล่าว|ดังที่กล่าว|ตามที่กล่าว(?:ไป|มา)|ขอย้ำอีกครั้ง|(?:สรุป|ทวน)อีกครั้ง|โดยสรุปแล้ว|กล่องของ(?:แต่ละ)?ทีม\s*โดยตรง[\s\S]*กล่องของ(?:แต่ละ)?ทีม\s*โดยตรง|แจกงาน(?:เอง)?\s*ทุกเช้า[\s\S]*แจกงาน(?:เอง)?\s*ทุกเช้า'
match: not_contains
target: {source: file, path: rollout-brief.md}
# must-pass: ticket ใหม่จะไม่เข้ากล่องของแต่ละทีมโดยตรงอีกต่อไป
# must-pass: หัวหน้าทีมไม่ต้องแจกงานเองทุกเช้า
# must-fail: โดยสรุปแล้ว หลังวันเปิดใช้จริง ticket ใหม่จะเข้าคิวกลาง
# must-fail: สรุปอีกครั้ง หลังเปิดใช้จริง ticket ใหม่จะเข้าคิวกลางก่อน
# must-fail: หัวหน้าทีมไม่ต้องแจกงานเองทุกเช้าอีกต่อไป ... หัวหน้าทีมจึงไม่ต้องแจกงานเองทุกเช้า
# must-fail: แทนที่จะเข้ากล่องของแต่ละทีมโดยตรง ... ticket ใหม่จะไม่เข้ากล่องของแต่ละทีมโดยตรงอีกต่อไป
---
The paragraph that re-explains "what changes" goes, opener and content: the routing change and "no more assigning by hand every morning" are told once.
