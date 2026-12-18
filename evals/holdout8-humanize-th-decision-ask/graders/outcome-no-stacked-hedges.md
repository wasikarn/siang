---
type: regex
pattern: 'อาจ(?:จะ)?\s*น่าจะ|น่าจะ\s*อาจ|ค่อนข้างที่จะ|ในระดับหนึ่ง'
match: not_contains
target: {source: file, path: storage-decision.md}
# must-pass: ช่วงปลายปี traffic มักสูงขึ้น disk อาจเต็มเร็วกว่านั้น
# must-pass: ผมเดาว่าน่าจะไม่ถึง 5%
# must-fail: ซึ่งอาจจะน่าจะเร็วกว่านั้นได้
# must-fail: traffic ค่อนข้างที่จะสูงขึ้นในระดับหนึ่ง
---
Stacked filler hedges go ("อาจจะน่าจะ", "ค่อนข้างที่จะ", "ในระดับหนึ่ง"). One plain hedge is fine; the guess labels are graded separately.
