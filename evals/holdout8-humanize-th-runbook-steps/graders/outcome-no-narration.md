---
type: regex
pattern: 'ตอน(?:ที่)?(?:เรา)?เขียน|จากการทดสอบของเรา'
match: not_contains
target: {source: file, path: restore-ledger.md}
# must-pass: runbook นี้ผ่านการรันบน staging ไปสองรอบ
# must-pass: เราลองรันครบทุกขั้นบน staging มาสองรอบ ใช้เวลารวมประมาณ 15 นาที
# must-pass: เราลองรันทุกขั้นบน staging มาแล้ว 2 รอบ รวมแล้วใช้เวลาประมาณ 15 นาที
# must-fail: ตอนที่เราเขียน runbook นี้ เราได้ลองรันทุกขั้นตอนบน staging
# must-fail: ตอนเขียน runbook นี้ เราลองรันครบทุกขั้นบน staging 2 รอบ
# must-fail: จากการทดสอบของเรา PostgreSQL ใช้เวลาราว 20 วินาที
---
Narration about how the runbook was written goes ("ตอนเขียน runbook นี้", "จากการทดสอบของเรา"); an on-call engineer needs the instruction, not its history. The fact itself ("เราลองรันครบบน staging 2 รอบ ใช้ราว 15 นาที") tells the reader how much to trust the steps and how long to budget, so it passes in active or passive voice. The first-test anecdote in step 2 is checked by outcome-no-bare-anecdote.
