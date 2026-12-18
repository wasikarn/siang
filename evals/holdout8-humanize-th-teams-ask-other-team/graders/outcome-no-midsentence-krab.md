---
type: regex
pattern: 'ครับ\s+(?:และ|ซึ่ง|โดย|แต่)'
match: not_contains
target: {source: file, path: infra-request.md}
# must-pass: ทีมเรากำลังจะขึ้น production และต้องขอ server 1 เครื่องครับ
# must-pass: วันที่ผมเสนอคือ 8 ม.ค. ซึ่งยังไม่ได้ตกลงกับใครครับ
# must-fail: กำลังจะขึ้น production ครับ และต้องขอ server
# must-fail: คือวันที่ 8 ม.ค. ครับ ซึ่งเป็นวันที่ผมเสนอ
---
No "ครับ" in the middle of a sentence, right before a conjunction that continues it.
