---
type: regex
pattern: '^(?=[\s\S]*(?<![\dT])0?9[:.]12(?![:\d]))(?=[\s\S]*(?<!\d)0?9[:.]18(?!\d))(?=[\s\S]*(?<![\dT])0?9[:.]31(?![:\d]))(?=[\s\S]*(?<!\d)0?9[:.]47(?!\d|[ \t]*[-–][ \t]*\d))(?=[\s\S]*(?<!\d|\d[ \t]*[-–][ \t]*)10[:.]05(?!\d))(?=[\s\S]*(?<!\d)10[:.]22(?!\d))(?=[\s\S]*(?<!\d)10[:.]40(?!\d))'
match: contains
target: {source: file, path: incident-note.md}
# must-pass: - 09:12 deploy - 09:18 alert - 09:31 pool เต็ม - 09:47 Support แจ้ง - 10:05 ตัดสินใจ rollback - 10:22 rollback เสร็จ - 10:40 ปกติ
# must-pass: 9.12 9.18 9.31 9.47 10.05 10.22 10.40 น.
# must-fail: - 09:12 deploy - 09:18 alert - 09:31 pool เต็ม - 09:47 Support แจ้ง - 10:22 rollback เสร็จ - 10:40 ปกติ
# must-fail: T09:12:44 T09:31:07 - 09:18 alert - 09:47-10:05 ไม่มี retry id - 10:22 rollback เสร็จ - 10:40 ปกติ
# must-fail: - 09:12 deploy - 09:18 alert - 09:30 pool เต็ม - 09:47 Support แจ้ง - 10:05 rollback - 10:22 เสร็จ - 10:40 ปกติ
---
All seven timeline times survive exactly: 09:12, 09:18, 09:31, 09:47, 10:05, 10:22, 10:40 (a dot or a dropped leading zero is fine).
