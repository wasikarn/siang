---
type: regex
pattern: '^(?=[\s\S]*logsearch-prod-b)(?=[\s\S]*วรวุฒิ)(?=[\s\S]*พุธ)(?=[\s\S]*(?<!\d)23\s*(?:ธ\.\s?ค\.|ธันวาคม|/12|Dec))(?=[\s\S]*7\.4\s*TB)(?=[\s\S]*(?<![\d.])9\s*TB)(?=[\s\S]*(?<![\d.])13\s*TB)(?=[\s\S]*(?<![\d.-])7\s*สัปดาห์)'
match: contains
target: {source: file, path: storage-decision.md}
# must-pass: คุณวรวุฒิครับ logsearch-prod-b ใช้ไป 7.4 TB จาก 9 TB จะเต็มในราว 7 สัปดาห์ A ขยายเป็น 13 TB ขอคำตอบภายในพุธที่ 23 ธ.ค.
# must-pass: คุณวรวุฒิ: logsearch-prod-b 7.4 TB/9 TB เต็มใน 7 สัปดาห์ ขยายเป็น 13 TB ตอบภายในวันพุธ 23 ธันวาคม
# must-fail: คุณวรวุฒิครับ logsearch-prod-b ใช้ไป 7.4 TB จาก 9 TB จะเต็มในราว 2 เดือน A ขยายเป็น 13 TB ขอคำตอบภายในพุธที่ 23 ธ.ค.
# must-fail: คุณวรวุฒิครับ cluster log ใช้ไป 7.4 TB จาก 9 TB จะเต็มในราว 7 สัปดาห์ A ขยายเป็น 13 TB ขอคำตอบภายในสัปดาห์หน้า
---
Names, sizes and the deadline survive: cluster logsearch-prod-b, คุณวรวุฒิ, 7.4 of 9 TB, full in about 7 weeks, 13 TB after option A, answer by Wednesday 23 December.
