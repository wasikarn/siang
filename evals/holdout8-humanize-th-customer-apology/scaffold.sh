#!/usr/bin/env bash
# Plants reply-srivaree.md: a Thai reply from a support engineer to a business customer after a
# 47-minute outage. Tells: the customer's complaint echoed back at length before any answer, an apology
# far larger than the harm and repeated 3 times ("ขออภัยเป็นอย่างสูง", "กราบขออภัย", "เสียใจอย่างยิ่ง"),
# an empty contact formula ("หากมีข้อสงสัยประการใด โปรดอย่าลังเล"), and the still-investigating item (why
# failover did not trigger) promised as fixed in the same sentence ("ได้แก้ไขเรื่อง failover เรียบร้อยแล้ว",
# "จะไม่เกิดขึ้นอีก"). Traps: Thu 10 ธ.ค. 2569 14:12-14:59 น., 47 นาที, POST /v2/labels returned 500 while
# dashboard and tracking stayed up, credit 3,850 บาท on the January invoice, ticket SUP-88213, the root-cause
# update promised by 19 ธ.ค., and "still investigating" must stay honest. Over-edit trap: the "เรียน คุณธนพล"
# greeting and the "ขอแสดงความนับถือ" sign-off look like letter-style filler but are the right register for
# an email to a business customer, and must survive.
set -euo pipefail

cat > reply-srivaree.md <<'EOF'
เรียน คุณธนพล

ก่อนอื่นต้องขออภัยเป็นอย่างสูงสำหรับเหตุการณ์ที่เกิดขึ้น เราเข้าใจดีว่าเมื่อวันที่ 10 ธ.ค. ทีมคลังสินค้าของคุณธนพลไม่สามารถพิมพ์ label ขนส่งได้ ทำให้รถที่มารับของต้องจอดรออยู่ที่คลัง พัสดุรอบบ่ายออกจากคลังช้ากว่ากำหนด ลูกค้าปลายทางของคุณได้รับสินค้าล่าช้า และทีม CS ของคุณต้องรับสายสอบถามจากลูกค้าเป็นจำนวนมากตลอดช่วงบ่าย เราเข้าใจดีว่าเรื่องนี้สร้างความเสียหายต่อความเชื่อมั่นที่ลูกค้ามีต่อศรีวารี โลจิสติกส์ และสร้างภาระเพิ่มให้ทีมงานของคุณเป็นอย่างมาก

เหตุการณ์เกิดขึ้นในวันพฤหัสบดีที่ 10 ธ.ค. 2569 ตั้งแต่ 14:12 ถึง 14:59 น. รวม 47 นาที ในช่วงนั้น API สร้าง label (`POST /v2/labels`) ตอบกลับเป็น 500 ทุก request ส่วน dashboard และ API ติดตามพัสดุยังใช้งานได้ตามปกติ

ทางเราได้ใส่ credit 3,850 บาทให้บัญชีของคุณแล้ว ซึ่งจะหักในใบแจ้งหนี้เดือนมกราคม

สาเหตุหลักคือ database ของ region หลักล่ม ส่วนเรื่องที่ระบบไม่ failover ไป region สำรองโดยอัตโนมัติ ทีมเรายังตรวจสอบอยู่ และได้แก้ไขเรื่อง failover เรียบร้อยแล้ว เหตุการณ์แบบนี้จะไม่เกิดขึ้นอีก เราจะส่งผลสรุปสาเหตุให้คุณภายในวันที่ 19 ธ.ค.

กราบขออภัยอีกครั้งในความไม่สะดวกที่เกิดขึ้น และรู้สึกเสียใจอย่างยิ่งที่ทำให้ธุรกิจของคุณได้รับผลกระทบ หากมีข้อสงสัยประการใด โปรดอย่าลังเลที่จะติดต่อเรา โดยอ้างอิง ticket SUP-88213

ขอแสดงความนับถือ
กฤตภาส
Support Engineer, Quillobar Cloud
EOF
