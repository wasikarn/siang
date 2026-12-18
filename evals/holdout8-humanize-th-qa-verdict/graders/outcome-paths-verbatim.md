---
type: regex
pattern: '^(?=[\s\S]*src/refund/settlement\.ts:218(?!\d))(?=[\s\S]*src/refund/webhook\.ts:74(?!\d))'
match: contains
target: {source: file, path: qa-verdict.md}
# must-pass: แก้ใน `src/refund/settlement.ts:218` ส่วน `src/refund/webhook.ts:74` log ซ้ำ
# must-pass: src/refund/settlement.ts:218 และ src/refund/webhook.ts:74
# must-fail: แก้ใน `settlement.ts:218` ส่วน `src/refund/webhook.ts:74` log ซ้ำ
# must-fail: src/refund/settlement.ts บรรทัด 218 และ src/refund/webhook.ts:74
---
Both file paths keep their exact form with the line number.
