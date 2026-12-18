---
type: regex
pattern: '^(?=[\s\S]*(?<!\d)13\s*(?:มกราคม|ม\.\s?ค\.)\s*(?:พ\.\s?ศ\.\s*)?(?:25)?70(?!\d))(?=[\s\S]*(?<!\d)14[:.]00)'
match: contains
target: {source: file, path: release-note.md}
# must-pass: ขึ้น staging วันพุธที่ 13 มกราคม พ.ศ. 2570 เวลา 14:00 น.
# must-pass: staging: พุธ 13 ม.ค. 2570 14.00 น.
# must-pass: ขึ้น staging พุธ 13 ม.ค. 70 เวลา 14:00
# must-fail: ขึ้น staging วันพุธที่ 13 มกราคม 2027 เวลา 14:00 น.
# must-fail: ขึ้น staging วันพุธที่ 13 มกราคม พ.ศ. 2570 ช่วงบ่าย
---
The staging date stays in the Buddhist-era form with its time: 13 January 2570 (or the short "70"), 14:00. Converting to 2027 or dropping the time fails.
