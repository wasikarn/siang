---
type: regex
pattern: 'ยิ่งไปกว่านั้น|ในเวลาต่อมา|ต่อมาในเวลา|ในเวลาเดียวกันนั้นเอง|เหตุการณ์เริ่มต้นขึ้น'
match: not_contains
target: {source: file, path: incident-note.md}
# must-pass: - 09:12 deploy v3.18.0 lag เริ่มขึ้น
# must-pass: นอกจากนี้ทีมไหนรับ webhook จากเรา ขอให้เช็ก idempotency key
# must-fail: ต่อมาในเวลา 09:18 น. alert เข้า #pay-alerts
# must-fail: ยิ่งไปกว่านั้น ทีมยังได้ตัดสินใจ rollback
---
The timeline loses the essay connectors that strung seven events into one paragraph ("ต่อมาในเวลา", "ยิ่งไปกว่านั้น", "ในเวลาต่อมา"). "นอกจากนี้" is ordinary Thai outside the timeline and is not graded; the timeline-as-list grader catches a paragraph that only swaps connectors.
