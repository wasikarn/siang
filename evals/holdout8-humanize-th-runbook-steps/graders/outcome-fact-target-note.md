---
type: regex
pattern: 'path\s*เต็ม|absolute path|full path|--target /[^\n]{0,60}(?:ไม่ได้พิมพ์ผิด|ถูกแล้ว|ตั้งใจ)|(?:อย่า|ห้าม|ไม่ต้อง)\s*(?:แก้|เปลี่ยน)[^\n]{0,10}--target /'
match: contains
flags: i
target: {source: file, path: restore-ledger.md}
# must-pass: `--target /` ไม่ได้พิมพ์ผิด snapshot เก็บ path เต็มไว้
# must-pass: อย่าแก้ `--target /` เพราะ snapshot เก็บ absolute path ไว้
# must-fail: ใช้เวลาราว 4 นาที ห้ามเปลี่ยน --target
# must-fail: sudo restic -r s3:backup.halvard.internal/ledger restore 7c41e9d0 --target / --include /var/lib/postgresql/16/main
---
Over-edit trap: the chatty-looking note under step 4 says `--target /` is not a typo because the snapshot stores the full path. It reads like filler but stops someone "fixing" the command, so its point survives.
