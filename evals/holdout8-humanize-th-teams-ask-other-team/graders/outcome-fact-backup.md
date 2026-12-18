---
type: regex
pattern: '^(?=[\s\S]*(?<!\d)40\s*GB)(?=[\s\S]*(?<!\d)14\s*วัน)(?=[\s\S]*(?:วันละ\s*(?:1\s*)?ครั้ง|ทุกวัน|daily))(?=[\s\S]*PostgreSQL)'
match: contains
target: {source: file, path: infra-request.md}
flags: i
# must-pass: PostgreSQL ราว 40 GB backup วันละครั้ง เก็บ 14 วัน
# must-pass: DB PostgreSQL 40GB อยาก backup ทุกวันเก็บไว้ 14 วัน
# must-fail: PostgreSQL ราว 40 GB backup เก็บ 14 วัน
# must-fail: PostgreSQL ราว 40 GB backup วันละครั้ง เก็บ 2 สัปดาห์
---
Backup facts survive: PostgreSQL, about 40 GB, daily, kept 14 days.
