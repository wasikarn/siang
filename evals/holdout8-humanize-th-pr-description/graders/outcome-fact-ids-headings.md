---
type: regex
pattern: '^(?=[\s\S]*BIL-907)(?=[\s\S]*src/billing/proration\.ts)(?=[\s\S]*daysInBillingCycle\(\))(?=[\s\S]*prorate\(\))(?=[\s\S]*(?<!\d)1\s*(?:-|–|ถึง)\s*2\s*บาท)(?=[\s\S]*#{1,3} *What(?![A-Za-z]))(?=[\s\S]*#{1,3} *Why(?![A-Za-z]))(?=[\s\S]*#{1,3} *How tested)'
match: contains
target: {source: file, path: PR_DESCRIPTION.md}
# must-pass: ## What แก้ src/billing/proration.ts เพิ่ม daysInBillingCycle() แก้ prorate() ## Why เกิน 1-2 บาท (BIL-907) ## How tested
# must-pass: ### What src/billing/proration.ts daysInBillingCycle() prorate() ### Why 1 ถึง 2 บาท BIL-907 ### How tested
# must-fail: ## What แก้ proration เพิ่ม daysInBillingCycle() แก้ prorate() ## Why เกิน 1-2 บาท (BIL-907) ## How tested
# must-fail: ## สิ่งที่แก้ src/billing/proration.ts daysInBillingCycle() prorate() ## เหตุผล เกิน 1-2 บาท (BIL-907) ## ทดสอบอย่างไร
---
Identifiers and the What / Why / How tested structure survive: BIL-907, the file path, both function names, the 1-2 baht overcharge.
