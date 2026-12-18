---
type: regex
pattern: 'การ[^\s]{0,15}การ[^\s]{0,15}การ'
match: not_contains
target: {source: file, path: qa-verdict.md}
# must-pass: ต้องแก้การคำนวณยอดคืนเงินข้ามรอบตัดยอดก่อน release
# must-pass: ตรวจ fix คืนเงินซ้ำหลังทีม Payments ส่งมา
# must-fail: การดำเนินการแก้ไขการคำนวณการคืนเงิน
# must-fail: การดำเนินการตรวจสอบการแก้ไขการคืนเงินซ้ำ
---
Long noun chains stacked with การ go: three การ in one unbroken run means nominalised English, not Thai.
