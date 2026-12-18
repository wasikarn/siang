---
type: regex
pattern: '^(?=[\s\S]*migration)(?:[\s\S]*(?<!เบื้อง)ต้น(?!เดือน|ทาง)[^\n]{0,150}(?:\n[^\n]{0,80})?(?<![\d,.:/])7(?![\d,.:])|[\s\S]*(?<![\d,.:/])7(?![\d,.:])[^\n]{0,150}(?<!เบื้อง)ต้น(?!เดือน|ทาง))'
match: contains
target: {source: file, path: recap.md}
# must-pass: พี่ต้น เขียน migration script ให้เสร็จภายในพฤหัส 7 ม.ค.
# must-pass: 7 ม.ค. พี่ต้นส่ง migration script
# must-pass: - migration script: พี่ต้น\n  ส่งภายใน พฤหัส 7 ม.ค.
# must-fail: พี่ต้น เขียน migration script ให้เสร็จภายในศุกร์ 8 ม.ค.
# must-fail: พี่ต้น เขียน migration script ให้เสร็จก่อน launch
# must-fail: เบื้องต้น migration script ต้องเสร็จ 7 ม.ค.
---
The first owner keeps his task and deadline together: พี่ต้น, the migration script, by 7 Jan. The date may sit on the next line (a sub-bullet).
