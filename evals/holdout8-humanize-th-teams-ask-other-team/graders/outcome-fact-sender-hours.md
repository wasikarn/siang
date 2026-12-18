---
type: regex
pattern: '^(?=[\s\S]*กฤตภาส)(?=[\s\S]*Store Apps)(?=[\s\S]*0?8[:.]00\s*(?:-|–|ถึง)\s*21[:.]00)'
match: contains
target: {source: file, path: infra-request.md}
# must-pass: ผมกฤตภาส ทีม Store Apps ระบบใช้ช่วง 08:00-21:00
# must-pass: กฤตภาส (Store Apps) ลูกค้าใช้ 8.00–21.00
# must-fail: ผม ทีม Store Apps ระบบใช้ช่วง 08:00-21:00
# must-fail: ผมกฤตภาส ทีม Store Apps ระบบใช้ช่วงกลางวัน
---
The sender, his team and the service hours survive.
