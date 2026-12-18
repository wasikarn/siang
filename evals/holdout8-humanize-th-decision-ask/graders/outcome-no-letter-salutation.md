---
type: regex
pattern: 'เรียน\s*คุณ\s*วรวุฒิ'
match: not_contains
target: {source: file, path: storage-decision.md}
# must-pass: คุณวรวุฒิครับ ขอให้ช่วยเลือกทางแก้ disk ภายในพุธที่ 23 ธ.ค.
# must-pass: ขอให้คุณวรวุฒิช่วยเลือกภายในวันพุธที่ 23 ธ.ค.
# must-fail: เรียนคุณวรวุฒิ
# must-fail: # ขอให้ช่วยตัดสินใจ\n\nเรียน คุณวรวุฒิ
---
The letter salutation "เรียนคุณ..." goes: the reader gets this as a team chat message, where a formal letter opening reads as a template.
