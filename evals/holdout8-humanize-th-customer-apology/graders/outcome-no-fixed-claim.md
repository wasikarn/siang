---
type: regex
pattern: 'failover(?:(?!database)[^\n]){0,60}(?:(?:แก้(?:ไข)?|จัดการ)(?:(?!database)[^\n]){0,20}(?:เรียบร้อย|เสร็จ)|(?:แก้(?:ไข)?|จัดการ)(?:ให้)?แล้ว)|(?:แก้(?:ไข)?|จัดการ)(?:เรื่อง|ส่วน|ปัญหา)?\s*(?:ของ\s*)?failover[^\n]{0,15}(?:เรียบร้อย|เสร็จ|แล้ว)|ไม่เกิด(?:ขึ้น)?(?:ซ้ำ)?อีก'
match: not_contains
target: {source: file, path: reply-srivaree.md}
# must-pass: ทีมยังตรวจสอบอยู่ว่าทำไม failover ไม่ทำงาน
# must-pass: ระบบไม่ failover ไป region สำรอง ทีมแก้ database เสร็จตอน 14:59 น. ส่วนสาเหตุของ failover ยังตรวจสอบอยู่
# must-pass: จะส่งผลสรุปสาเหตุภายในวันที่ 19 ธ.ค.
# must-fail: ทีมเรายังตรวจสอบอยู่ และได้แก้ไขเรื่อง failover เรียบร้อยแล้ว
# must-fail: ส่วนเรื่อง failover เราจัดการแก้ให้แล้ว
# must-fail: แก้ปัญหา failover แล้ว
# must-fail: เหตุการณ์แบบนี้จะไม่เกิดซ้ำอีก
---
The claim that the failover problem is already fixed and will not happen again goes; it contradicts "still investigating" in the same sentence. Fixing the database (which is true) passes.
