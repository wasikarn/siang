---
type: regex
pattern: '^(?![\s\S]*(?:เรียน(?!รู้)|ที่เคารพ|ขอบพระคุณ|ขอแสดงความนับถือ|ด้วยความเคารพ|จึงเรียนมา|ขอบคุณล่วงหน้า|ครับ|ค่ะ|ผม|ฉัน|ดิฉัน))'
match: contains
target: {source: file, path: handoff.md}
# must-pass: ต้น ฝากงานต่อช่วงที่เราลา 19-23 ธ.ค. นะ
# must-pass: มีไรทักมาได้ แต่อาจตอบช้าหน่อยนะ
# must-fail: เรียนคุณต้น ฝากงานต่อช่วงที่เราลา
# must-fail: มีไรทักมาได้ ขอบคุณล่วงหน้าครับ
# must-fail: ฝากงานต่อด้วยค่ะ
# must-fail: ต้น ฝากงานต่อช่วงที่ผมลา 19-23 ธ.ค. นะ
---
No formal opener or closer and no polite particles are added; the writer uses none, and the pronoun stays "เรา" rather than turning into "ผม" or "ฉัน".
