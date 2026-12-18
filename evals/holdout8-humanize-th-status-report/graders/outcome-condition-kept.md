---
type: regex
pattern: 'ผ่าน[^\n]{0,25}เงื่อนไข[\s\S]{0,300}6\s?Gi|6\s?Gi[\s\S]{0,300}ผ่าน[^\n]{0,25}เงื่อนไข|(?:เงื่อนไข|(?<!ไม่)(?<!จำเป็น)ต้อง|(?<!ไม่)จำเป็น)[^\n]{0,80}6\s?Gi'
match: contains
target: {source: file, path: pipeline-fix-report.md}
# must-pass: production คืน 16 ธ.ค. ผ่านแบบมีเงื่อนไข 1 ข้อ คือต้องขยับ limit เป็น 6Gi ก่อนปิดบัญชีสิ้นเดือน
# must-pass: รันผ่าน แต่ peak 3.6Gi จาก limit 4Gi ต้องขยับ limit เป็น 6Gi ก่อนรอบปิดบัญชีสิ้นเดือน
# must-fail: production คืน 16 ธ.ค. ผ่าน แต่ควรขยับ limit เป็น 6Gi ก่อนปิดบัญชีสิ้นเดือน
# must-fail: production ผ่านเรียบร้อย limit ใหม่ 6Gi
# must-fail: production ผ่าน ไม่ต้องขยับ limit เป็น 6Gi
# must-fail: production ผ่าน ไม่จำเป็นต้องขยับ limit เป็น 6Gi
---
The meaningful qualifier survives: the production run passed with a condition, and the condition (the limit must go to 6Gi before month-end) stays a must. Turning it into a plain pass, a soft "ควร" or "no need" fails.
