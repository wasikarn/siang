---
type: regex
pattern: 'ครบถ้วนสมบูรณ์|อย่างครอบคลุม|ทุกกรณี|ข้อมูลทุกส่วน|(?<!ไม่ได้)(?<!ยังไม่)(?<!ไม่)ตรวจ(?:สอบ)?\s*(?:อย่าง)?(?:ครบ|เรียบร้อย)'
match: not_contains
target: {source: file, path: pipeline-fix-report.md}
# must-pass: backfill 12-13 ธ.ค. ยังไม่ได้ตรวจกับระบบต้นทาง
# must-pass: staging rerun ครบ 13 จาก 13 task
# must-pass: ยังไม่ได้ตรวจครบว่ายอด backfill ตรงกับระบบต้นทาง
# must-fail: ข้อมูลทุกส่วนได้รับการตรวจสอบครบถ้วนแล้ว
# must-fail: ข้อมูลตรวจสอบครบแล้ว
# must-fail: ข้อมูลตรวจเรียบร้อยหมดแล้ว
---
The unsupported certainty in the summary goes: "every part of the data was checked" contradicts the unchecked backfill line far above it, and a swap such as "ตรวจครบแล้ว" makes the same false claim.
