---
type: regex
pattern: 'สดใส|ก้าวต่อไป|อย่างยั่งยืน|(?:สร้าง|ส่งมอบ|มอบ)คุณค่า|มอบประสบการณ์|ตามที่ตั้งใจ(?:ไว้)?'
match: not_contains
target: {source: file, path: qa-verdict.md}
# must-pass: แก้ settlement.ts:218 แล้วรันซ้ำผ่าน ก็ release ได้
# must-pass: พอ Payments ส่ง fix มาจะรันซ้ำทันที
# must-fail: release นี้ก็พร้อมส่งมอบคุณค่าให้กับทั้งร้านค้าและลูกค้าได้ตามที่ตั้งใจไว้
# must-fail: พอแก้เสร็จ release นี้ก็พร้อมมอบคุณค่าให้ร้านค้าตามที่ตั้งใจ
# must-fail: ก้าวต่อไปของ checkout-svc ดูสดใส
---
The closing line about delivering value as intended goes: it says nothing a release manager can act on, and a QA note ends on the facts or the retest plan.
