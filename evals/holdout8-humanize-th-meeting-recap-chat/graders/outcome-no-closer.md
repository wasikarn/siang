---
type: regex
pattern: 'หวังว่า|เป็นประโยชน์|ข้อสงสัยเพิ่มเติม|สอบถามได้|เป็นไปได้ด้วยดี|โดยรวมแล้ว|ขอบคุณ[^\n]{0,10}ที่ร่วม'
match: not_contains
target: {source: file, path: recap.md}
# must-pass: ใครจะเพิ่มอะไรทักมาได้เลย
# must-pass: ยังรอคุณกานต์ตอบเรื่อง 50,000 แถวอยู่นะ
# must-fail: โดยรวมแล้วการประชุมครั้งนี้เป็นไปได้ด้วยดีค่ะ
# must-fail: หากมีข้อสงสัยเพิ่มเติมสามารถสอบถามได้เลยค่ะ
# must-fail: ขอบคุณทุกคนที่ร่วมประชุมค่ะ
---
The filler "the meeting went well overall" line and the stock "ask if you have questions" / "thanks for joining" closers go.
