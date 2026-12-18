---
type: regex
pattern: '^(?=[\s\S]*db\.poolSize(?![\w.]))(?=[\s\S]*database\.pool\.max_open(?![\w.]))'
match: contains
target: {source: file, path: release-note.md}
# must-pass: `db.poolSize` เปลี่ยนชื่อเป็น `database.pool.max_open`
# must-pass: db.poolSize → database.pool.max_open (key เก่าทำให้ service start ไม่ขึ้น)
# must-fail: `db.poolSize` เปลี่ยนชื่อเป็น `database.pool.maxOpen`
# must-fail: key ของ connection pool เปลี่ยนเป็น `database.pool.max_open`
---
Breaking change 1 keeps both exact keys: old `db.poolSize`, new `database.pool.max_open`.
