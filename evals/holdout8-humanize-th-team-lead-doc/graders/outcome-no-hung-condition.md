---
type: regex
pattern: '(?:สัปดาห์นี้\s*ถ้าทีม|11\s*ม\.\s?ค\.\s*ถ้าลูกทีม|ล่วงหน้า\s*ถ้าลูกทีม)(?![^\n]{0,60}?(?<!และ\s?)ให้)'
match: not_contains
target: {source: file, path: rollout-brief.md}
# must-pass: ถ้าทีมคุณมีคนเข้ากะดึก อ่านให้จบภายในสัปดาห์นี้
# must-pass: ลูกทีมคนไหนเพิ่งย้ายมาจากทีมอื่น ให้เพิ่มทักษะผ่านหน้า Skills ก่อนวันที่ 11 ม.ค.
# must-pass: ให้เพิ่มทักษะผ่านหน้า Skills ก่อนวันที่ 11 ม.ค. ถ้าลูกทีมมีวันลาในเดือนมกราคม ให้ตั้งสถานะลาไว้ล่วงหน้า
# must-fail: หัวหน้าทีมควรอ่านให้จบภายในสัปดาห์นี้ถ้าทีมของคุณมีคนเข้ากะดึก
# must-fail: ให้เพิ่มทักษะใหม่ผ่านหน้า Skills ก่อนวันที่ 11 ม.ค. ถ้าลูกทีมคนไหนเพิ่งย้ายมาจากทีมอื่น และให้ตั้งสถานะลาในระบบล่วงหน้าถ้าลูกทีมมีวันลา
---
Instructions no longer hang their condition at the end, English style ("do X before 11 Jan if a member just moved"): a team lead scanning for what applies to them needs the "if" first. A condition that opens the next instruction ("... 11 ม.ค. ถ้าลูกทีมมีวันลา ให้ ...") is condition-first and passes.
