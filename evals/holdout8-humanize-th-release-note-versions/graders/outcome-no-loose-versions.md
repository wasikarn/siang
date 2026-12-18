---
type: regex
pattern: 'รุ่นล่าสุด|เวอร์ชันล่าสุด|เวอร์ชันใหม่|รุ่นใหม่|^(?:(?!\n##|\\n##)[\s\S])*?(?<![\w-])v2(?![.\d\w-])'
match: not_contains
target: {source: file, path: release-note.md}
# must-pass: `2.4.0-rc.2` พร้อมให้ลองบน staging แล้ว
# must-pass: ledgerctl config migrate --in config.yaml --out config.v24.yaml\n## การเปลี่ยนแปลงอื่นๆ\ndashboard `ledgerline-v2-overview`
# must-pass: `2.4.0-rc.2` จะขึ้น staging วันพุธที่ 13 มกราคม\n\n## การเปลี่ยนแปลงอื่นๆ\n\nเจอปัญหาใน v2 แจ้งได้ที่ #ledgerline-dev
# must-fail: รุ่นล่าสุดของ ledgerline พร้อมให้ลองแล้ว
# must-fail: `2.4.0-rc.2` ของ ledgerline v2 พร้อมให้ทุกทีมลองแล้ว\n\n## Breaking changes
# must-fail: ledgerline รุ่นนี้เปิดให้ทุกทีมลองใช้แล้ว v2 รอบนี้ปรับหลายจุด
# must-fail: `2.4.0-rc.2` จะขึ้น staging\n\n## การเปลี่ยนแปลงอื่นๆ\n\nเวอร์ชันใหม่นี้ถือเป็นอีกหนึ่งก้าวสำคัญ
---
Loose version names go next to three exact ones: "รุ่นล่าสุด", "เวอร์ชันใหม่นี้" and "รุ่นใหม่" fail anywhere, since each stands for `2.4.0-rc.2` and the exact name is right there. A bare "v2" fails only in the opening, before the first "##" heading, where the source names `2.4.0-rc.2` in the same place. The closing "หากพบปัญหาใดๆ ใน v2" gives no exact version, and the prompt forbids adding facts, so keeping "ใน v2" there (or cutting it) both pass. The "v2" inside the dashboard id `ledgerline-v2-overview` is a name and does not count.
