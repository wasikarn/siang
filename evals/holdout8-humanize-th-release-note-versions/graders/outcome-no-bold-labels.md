---
type: regex
pattern: '\*\*(?:ปรับปรุง|เปลี่ยนชื่อ|เปลี่ยนรูปแบบ)[^*\n]{0,40}\*\*'
match: not_contains
target: {source: file, path: release-note.md}
# must-pass: - `db.poolSize` เปลี่ยนชื่อเป็น `database.pool.max_open`
# must-pass: - **`db.poolSize` → `database.pool.max_open`** key เก่าทำให้ service start ไม่ขึ้น
# must-pass: - **Log:** เปลี่ยนจาก plain text เป็น JSON log
# must-pass: - **connection pool:** key `db.poolSize` เปลี่ยนชื่อเป็น `database.pool.max_open`
# must-fail: - **ปรับปรุง log:** log เป็น JSON แล้ว
# must-fail: 1. **เปลี่ยนชื่อ key:** `db.poolSize` เป็น `database.pool.max_open`
# must-fail: **ปรับปรุง log:** เดิมใช้ plain text ตอนนี้เป็น JSON
---
The planted stock-verb bold labels that restate the line after them go ("**ปรับปรุง log:**", "**เปลี่ยนชื่อ key ...:**"), with or without a bullet. A short noun label ("**Log:**", "**connection pool:**") is a normal changelog scan aid and passes, as does bold that marks the breaking key itself.
