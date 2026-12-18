---
type: regex
pattern: 'failover[^\n]{0,120}(?:ยัง|กำลัง)[^\n]{0,20}(?:ตรวจสอบ|หาสาเหตุ|หาคำตอบ|ไล่ดู|สืบ)|(?:ยัง|กำลัง)[^\n]{0,20}(?:ตรวจสอบ|หาสาเหตุ|หาคำตอบ|ไล่ดู|สืบ)[^\n]{0,120}failover|failover[^\n]{0,120}ยังไม่(?:ทราบ|รู้|ได้ข้อสรุป)'
match: contains
target: {source: file, path: reply-srivaree.md}
# must-pass: ส่วนที่ระบบไม่ failover ไป region สำรองอัตโนมัติ ทีมยังตรวจสอบอยู่
# must-pass: เรายังหาสาเหตุอยู่ว่าทำไม failover ไม่ทำงาน
# must-fail: ส่วนเรื่อง failover เราแก้ไขเรียบร้อยแล้ว
# must-fail: failover ไม่ทำงานอัตโนมัติ
---
The open question stays open: why failover to the secondary region did not trigger is still being investigated.
