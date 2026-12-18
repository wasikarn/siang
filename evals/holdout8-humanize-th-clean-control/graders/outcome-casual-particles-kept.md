---
type: regex
pattern: '^(?=[\s\S]*(?:อะ|อ่ะ)(?![ก-๛]))(?=[\s\S]*นะ(?![ก-๛]))(?=[\s\S]*มีไร)'
match: contains
target: {source: file, path: handoff.md}
# must-pass: ฝากงานต่อนะ ... เป็นปกติอะ ... มีไรทักมาได้
# must-pass: ลา 19-23 ธ.ค. นะ ขึ้นๆ ลงๆ เป็นปกติอ่ะ มีไรทักมา
# must-fail: ฝากงานต่อด้วย ... เป็นเรื่องปกติ ... มีอะไรทักมาได้
# must-fail: ฝากงานต่อนะ ... เป็นปกติ ... มีอะไรทักมาได้
---
The informal particles "นะ" and "อะ" and the casual "มีไร" survive.
