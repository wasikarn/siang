---
type: regex
pattern: '^(?=[\s\S]*(?<!\d)13\s*(?:จาก|/|ใน)\s*13(?!\d)|[\s\S]*(?:ทั้ง(?:หมด)?|ครบ(?:ทั้ง)?)\s*13\s*task)(?=[\s\S]*(?<!\d)3\s*(?:จาก|/|ใน)\s*3(?!\d)|[\s\S]*(?<!\d)3\s*ครั้ง)(?=[\s\S]*(?<!\d)137(?!\d))(?=[\s\S]*(?:exit|code)\s*(?:เป็น\s*)?`?0(?!\d))'
match: contains
target: {source: file, path: pipeline-fix-report.md}
flags: i
# must-pass: ล้มด้วย exit code 137 staging ผ่าน 13 จาก 13 task (exit code 0) retry 3 จาก 3 ครั้ง
# must-pass: exit 137 ... rerun 13/13 task จบที่ exit 0 จำลอง OOM 3/3 ครั้ง
# must-pass: exit code `137` ... rerun ทั้ง 13 task จบด้วย exit code `0` จำลอง OOM 3 ครั้ง กลับมาต่อได้ทุกครั้ง
# must-fail: ล้มด้วย OOM staging ผ่าน 13 จาก 13 task (exit code 0) retry 3 จาก 3 ครั้ง
# must-fail: exit code 137 staging ผ่านทุก task exit code 0 retry 3 จาก 3 ครั้ง
---
The counts and exit codes survive: exit code 137, 13 of 13 tasks, exit code 0, 3 of 3 attempts. "Every task passed" drops the count; backticks around a code and "ทั้ง 13 task" / "3 ครั้ง" are fine.
