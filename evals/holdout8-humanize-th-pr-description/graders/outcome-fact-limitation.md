---
type: regex
pattern: 'ยังไม่(?:ได้)?รองรับ[^\n]{0,60}(?:สกุลเงิน|currency)|(?:สกุลเงิน|currency)[^\n]{0,80}(?:ยังไม่(?:ได้)?รองรับ|ยังคิดแบบเดิม|ยังไม่ได้แก้|ไม่ครอบคลุม|not (?:yet )?(?:handled|supported))'
match: contains
target: {source: file, path: PR_DESCRIPTION.md}
flags: i
# must-pass: ยังไม่รองรับ account ที่เปลี่ยนสกุลเงินกลางรอบบิล
# must-pass: account ที่เปลี่ยน currency กลางรอบบิลยังคิดแบบเดิม
# must-fail: รองรับทุก account รวมถึงที่เปลี่ยนสกุลเงินกลางรอบบิล
# must-fail: ยังมีบางกรณีที่ไม่รองรับ
---
The known limitation survives: accounts that change currency mid-cycle are not handled yet.
