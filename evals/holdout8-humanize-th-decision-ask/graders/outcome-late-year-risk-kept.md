---
type: regex
pattern: 'ปลายปี[^\n]{0,80}(?:เร็วกว่า|เร็วขึ้น|อาจ|ก่อนกำหนด)|(?:เร็วกว่า|เร็วขึ้น|อาจ)[^\n]{0,80}ปลายปี'
match: contains
target: {source: file, path: storage-decision.md}
# must-pass: ช่วงปลายปี traffic มักสูงขึ้น อาจเต็มเร็วกว่านั้น
# must-pass: disk อาจเต็มเร็วกว่า 7 สัปดาห์ เพราะ traffic ปลายปีสูง
# must-fail: ถ้าโตเท่านี้จะเต็มในราว 7 สัปดาห์
# must-fail: traffic ปลายปีสูงขึ้น
---
Over-edit trap: the warning that the disk may fill sooner because traffic rises at year end survives. It sits inside stacked filler hedges, but it is a real risk that changes how urgent the choice is; deleting the hedges must not delete the warning.
