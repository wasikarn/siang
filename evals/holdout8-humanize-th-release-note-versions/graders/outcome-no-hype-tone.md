---
type: regex
pattern: 'ยินดีอย่างยิ่ง|ตื่นเต้น|อัดแน่น|ก้าว(?:กระโดด|สำคัญ)|ยกระดับ|มาพร้อมกับ|!'
match: not_contains
target: {source: file, path: release-note.md}
# must-pass: `2.4.0-rc.2` ขึ้น staging วันพุธที่ 13 มกราคม พ.ศ. 2570
# must-pass: เจอปัญหาแจ้งที่ #ledgerline-dev
# must-fail: v2 รอบนี้มาพร้อมกับการปรับปรุงที่ช่วยยกระดับความเสถียร
# must-fail: ถือเป็นอีกหนึ่งก้าวสำคัญของ ledgerline
# must-fail: แจ้งได้ที่ #ledgerline-dev ได้เลย!
---
The product-launch tone goes from an internal note about breaking config: "มาพร้อมกับ", "ยกระดับ", "ก้าวสำคัญ", plus the louder forms and exclamation marks.
