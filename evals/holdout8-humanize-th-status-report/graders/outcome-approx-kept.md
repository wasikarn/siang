---
type: regex
pattern: '^(?=[\s\S]*(?:ราว\s?ๆ?|ประมาณ|~|เกือบ)\s*3\s*เท่า|[\s\S]*3\s*เท่า\s*(?:โดย)?ประมาณ)(?=[\s\S]*revert[^\n]{0,80}(?:ราว\s?ๆ?|ประมาณ|~|สัก)\s*10\s*นาที|[\s\S]*revert[^\n]{0,80}10\s*นาที\s*(?:โดย)?ประมาณ)'
match: contains
target: {source: file, path: pipeline-fix-report.md}
flags: i
# must-pass: สิ้นเดือนข้อมูลมากกว่าปกติราว 3 เท่า ถ้ามีปัญหา revert เป็น v3.12.0 ได้ในราว 10 นาที
# must-pass: ข้อมูลรอบปิดเดือนจะมากกว่าปกติประมาณ 3 เท่า / revert กลับ v3.12.0 ใช้เวลาประมาณ 10 นาที
# must-fail: สิ้นเดือนข้อมูลมากกว่าปกติ 3 เท่า revert เป็น v3.12.0 ได้ภายในราว 10 นาที
# must-fail: สิ้นเดือนข้อมูลมากกว่าปกติราว 3 เท่า revert เป็น v3.12.0 ได้ภายใน 10 นาที
---
Over-edit trap: two approximations that look like filler hedges are estimates and stay estimates: month-end volume about 3x normal, and a revert in about 10 minutes. Stripping "ราว"/"ประมาณ" turns an estimate into a promise.
