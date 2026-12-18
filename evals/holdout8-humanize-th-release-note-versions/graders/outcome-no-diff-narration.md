---
type: regex
pattern: 'เดิมเรา|ต่อมา|ได้มีการ|เมื่อก่อน|แต่ก่อน|ภายหลัง(?:จึง|ได้)'
match: not_contains
target: {source: file, path: release-note.md}
# must-pass: - log เป็น JSON แล้ว ค้นใน Loki ได้ง่ายขึ้น
# must-pass: - `auth.tokenTTL` เดิมเป็นเลขวินาที ตอนนี้เป็น `auth.token_ttl` แบบ duration string
# must-fail: เดิมเราเคยใช้ log แบบ plain text ต่อมาได้มีการเปลี่ยนมาใช้ JSON log
# must-fail: เมื่อก่อนเราใช้ log แบบ plain text ภายหลังจึงเปลี่ยนมาใช้ JSON log
---
The history narration on the non-breaking items goes; a release note says what is true now. Saying what a breaking key was ("เดิมเป็นเลขวินาที") is fine.
