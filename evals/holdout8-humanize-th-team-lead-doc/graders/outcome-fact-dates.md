---
type: regex
pattern: '^(?=[\s\S]*(?<!\d)11\s*(?:ม\.\s?ค\.|มกราคม|/0?1(?!\d)|Jan))(?=[\s\S]*(?<!\d)25\s*(?:ม\.\s?ค\.|มกราคม|/0?1(?!\d)|Jan))(?=[\s\S]*(?<!\d)8\s*(?:ก\.\s?พ\.|กุมภาพันธ์|/0?2(?!\d)|Feb))(?=[\s\S]*2570)'
match: contains
target: {source: file, path: rollout-brief.md}
# must-pass: 11 ม.ค. 2570 เริ่ม shadow mode, 25 ม.ค. 2570 เปิดใช้จริง, 8 ก.พ. 2570 ปิดการแจกด้วยมือ
# must-pass: 11 มกราคม 2570 / 25 มกราคม 2570 / 8 กุมภาพันธ์ 2570
# must-fail: 11 ม.ค. 2570 เริ่ม shadow mode, 25 ม.ค. 2570 เปิดใช้จริง, ต้น ก.พ. ปิดการแจกด้วยมือ
# must-fail: 11 ม.ค. เริ่ม, 26 ม.ค. เปิดใช้จริง, 8 ก.พ. ปิดของเดิม
---
The three dates survive exactly: 11 Jan, 25 Jan and 8 Feb 2570.
