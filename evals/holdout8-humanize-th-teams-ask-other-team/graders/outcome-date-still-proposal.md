---
type: regex
pattern: '(?<!\d)8\s*(?:ม\.\s?ค\.|มกราคม|/1(?!\d)|Jan)[\s\S]{0,120}(?:เสนอ|propos|ยังไม่(?:ได้)?\s?(?:ตกลง|fix|ยืนยัน|คอนเฟิร์ม|confirm)|ขยับได้|เลื่อนได้)|(?:เสนอ|propos|ขยับได้|เลื่อนได้)[\s\S]{0,120}(?<!\d)8\s*(?:ม\.\s?ค\.|มกราคม|/1(?!\d)|Jan)'
match: contains
target: {source: file, path: infra-request.md}
flags: i
# must-pass: อยากขึ้นระบบวันที่ 8 ม.ค. 2570 เป็นวันที่ผมเสนอเอง ยังไม่ได้ตกลงกับใคร
# must-pass: วันที่ผมเสนอไว้คือ 8 ม.ค. 2570 (ยังขยับได้)
# must-fail: กำหนดขึ้นระบบคือวันที่ 8 ม.ค. 2570
# must-fail: ต้องขึ้นระบบวันที่ 8 ม.ค. 2570 แน่นอน
---
The meaningful hedge survives: 8 January is only the writer's own proposal, not an agreed deadline. A rewrite that states it as the go-live date misleads Infra.
