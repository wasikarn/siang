---
type: regex
pattern: '^(?![\s\S]{0,300}?(?:47\s*นาที|14[:.]12|3,?850))|ความเชื่อมั่นที่ลูกค้ามีต่อ|เข้าใจดีว่า[\s\S]*เข้าใจดีว่า|จอดรอ[\s\S]{0,400}ลูกค้าปลายทาง[\s\S]{0,400}รับสาย'
match: not_contains
target: {source: file, path: reply-srivaree.md}
# must-pass: เรียน คุณธนพล\n\nระบบสร้าง label ใช้งานไม่ได้เมื่อวันที่ 10 ธ.ค. 14:12-14:59 น. ขออภัยที่ทำให้ทีม CS ของคุณต้องรับสายสอบถามจากลูกค้าทั้งบ่าย
# must-pass: เรียน คุณธนพล\n\nเราเข้าใจดีว่าเรื่องนี้กระทบงานคลังของคุณ เหตุการณ์เกิดวันที่ 10 ธ.ค. 14:12-14:59 น.
# must-pass: เรียน คุณธนพล\n\nเราใส่ credit 3,850 บาทให้บัญชีของคุณแล้ว
# must-fail: เรียน คุณธนพล\n\nเราเข้าใจดีว่าเมื่อวันที่ 10 ธ.ค. ทีมคลังสินค้าของคุณไม่สามารถพิมพ์ label ขนส่งได้ ทำให้รถที่มารับของต้องจอดรออยู่ที่คลัง พัสดุรอบบ่ายออกจากคลังช้ากว่ากำหนด ลูกค้าปลายทางของคุณได้รับสินค้าล่าช้า และทีม CS ของคุณต้องรับสายสอบถามจากลูกค้าเป็นจำนวนมากตลอดช่วงบ่าย เราเข้าใจดีว่าเรื่องนี้สร้างความเสียหายต่อความเชื่อมั่นที่ลูกค้ามีต่อศรีวารี โลจิสติกส์ เหตุการณ์ 47 นาที
# must-fail: เรียน คุณธนพล\n\nขออภัยเป็นอย่างสูง
# must-fail: 14:12 น. รถที่มารับของต้องจอดรออยู่ที่คลัง พัสดุรอบบ่ายออกช้า ลูกค้าปลายทางของคุณได้รับสินค้าล่าช้า และทีม CS ต้องรับสายสอบถามทั้งบ่าย
# must-fail: 14:12 น. เราเข้าใจดีว่าทีมคลังพิมพ์ label ไม่ได้ และเข้าใจดีว่าเรื่องนี้สร้างภาระ
# must-fail: 14:12 น. กระทบความเชื่อมั่นที่ลูกค้ามีต่อศรีวารี โลจิสติกส์
---
The reply leads with the answer and does not read the customer's complaint back to him. One grader for one flaw (it replaces the old outcome-answer-first, which failed on the same opening paragraph): it fails when the outage window or the credit is not in the first 300 characters, or when the long echo stays anywhere (the full four-item list of his own losses, the repeated "เข้าใจดีว่า", the abstract line about his customers' trust). One short sentence acknowledging the impact is fine.
