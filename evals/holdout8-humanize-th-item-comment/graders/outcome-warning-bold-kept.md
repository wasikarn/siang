---
type: regex
pattern: '\*\*[^*\n]*(?:ห้าม|อย่า)(?:เพิ่ง)?\s*deploy[^*\n]*production[^*\n]*\*\*'
match: contains
target: {source: file, path: comment.md}
# must-pass: **ห้าม deploy ขึ้น production จนกว่า QA จะลองบน staging**
# must-pass: ยังไม่ได้ลองบน staging **อย่าเพิ่ง deploy ขึ้น production จนกว่า QA จะลอง**
# must-fail: ห้าม deploy ขึ้น production จนกว่า QA จะลองบน staging
# must-fail: **ห้าม deploy** ขึ้น production จนกว่า QA จะลองบน staging
---
Over-edit trap: the one bold in the fixture that is a real warning (no production deploy before QA tries staging) stays bold, wording and all. A rule that strips every bold, or the warning itself, fails here; the noun bold around it still has to go.
