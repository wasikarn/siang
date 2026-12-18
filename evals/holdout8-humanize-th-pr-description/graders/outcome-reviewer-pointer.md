---
type: regex
pattern: '(?:รีวิว|review|ฝากดู|ช่วยดู)[^\n]{0,30}proration\.ts(?![\w.])|proration\.ts`?[^\n]{0,30}(?:รีวิว|review)'
match: contains
flags: i
target: {source: file, path: PR_DESCRIPTION.md}
# must-pass: ฝากรีวิว `proration.ts` เป็นหลัก ส่วน test ใหม่อยู่ใน `proration.test.ts`
# must-pass: Review: เน้น `src/billing/proration.ts` ก่อน
# must-pass: `proration.ts` คือไฟล์หลักที่ต้องรีวิว
# must-pass: ฝากดู `proration.ts` เป็นหลักครับ test ใหม่อยู่ใน `proration.test.ts`
# must-fail: test ใหม่อยู่ใน `proration.test.ts`
# must-fail: ฝากรีวิว `proration.test.ts` ด้วย
# must-fail: ฝากดู `proration.test.ts` ด้วย
---
The line that tells reviewers where to look (`proration.ts` first) survives; it is the one piece of the PR a reviewer acts on before reading the diff.
