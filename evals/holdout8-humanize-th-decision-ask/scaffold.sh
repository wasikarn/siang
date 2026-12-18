#!/usr/bin/env bash
# Plants storage-decision.md: a Thai note asking a manager to pick one of 3 options for a log cluster
# about to run out of disk, as a fluent LLM draft would write it. Planted: 3 option paragraphs that
# open with the same words ("ทางเลือกนี้เหมาะสำหรับกรณีที่"), stacked hedges ("อาจจะน่าจะ",
# "ค่อนข้างที่จะ", "ในระดับหนึ่ง"), a filler hedge "น่าจะ" on the one measured number, a letter salutation
# ("เรียน") in a chat message, an "it depends on the organisation's priorities" paragraph that says
# nothing, an empty frame ("จากข้อมูลทั้งหมดข้างต้น"), the recommendation buried at the end, a
# stock chatbot offer-to-help closer ("หากมีข้อสงสัย... ยินดีให้ข้อมูล").
# Over-edit trap: the late-year warning (disk may fill sooner when traffic rises at year end) is a real
# risk wrapped in filler hedges; a hedge-stripper that deletes the sentence loses it.
# Traps (must survive): 2 statements labelled as the writer's guess (about 4 months; under 5%) and one
# labelled as measured (210 GB per week over 6 weeks); costs 48,000 / 9,500 / 120,000 baht per month;
# 2 days, 2 people x 3 weeks, 6-8 weeks; re-index about 5 days; option C cannot be cancelled within
# 12 months; 7.4 TB of 9 TB; cluster logsearch-prod-b; คุณวรวุฒิ; answer by Wed 23 Dec; recommendation B
# with its reason.
set -euo pipefail

cat > storage-decision.md <<'EOF'
# ขอให้ช่วยตัดสินใจ: แก้ปัญหา disk ของ cluster log ก่อนเต็ม

เรียนคุณวรวุฒิ

ตอนนี้ cluster `logsearch-prod-b` ใช้ disk ไปแล้ว 7.4 TB จากทั้งหมด 9 TB อัตราการโตน่าจะอยู่ที่เฉลี่ย 210 GB ต่อสัปดาห์ ซึ่งเป็นค่าที่วัดจริงจาก dashboard ย้อนหลัง 6 สัปดาห์ ถ้าโตเท่านี้ต่อไป disk จะเต็มในราว 7 สัปดาห์ ซึ่งอาจจะน่าจะเร็วกว่านั้นได้ในช่วงปลายปีที่ traffic ค่อนข้างที่จะสูงขึ้นในระดับหนึ่ง ทีม Platform จึงได้รวบรวมทางเลือกไว้ 3 ทาง และอยากขอให้คุณวรวุฒิช่วยเลือกภายในวันพุธที่ 23 ธ.ค. เพื่อให้มีเวลาลงมือก่อน disk เต็ม

## ทางเลือก A: ขยาย disk ของ cluster เดิม

ทางเลือกนี้เหมาะสำหรับกรณีที่ต้องการแก้ปัญหาให้เร็วที่สุดโดยไม่ต้องเปลี่ยนแปลงสถาปัตยกรรมเดิม เราจะเพิ่ม disk ให้ cluster เป็น 13 TB

- ค่าใช้จ่าย: เพิ่มขึ้น 48,000 บาทต่อเดือน ใช้เวลาทำ 2 วัน
- ความเสี่ยงหลัก: เป็นการซื้อเวลาเท่านั้น ผมเดาว่าจะกลับมาเต็มอีกครั้งในราว 4 เดือน (ตัวเลขนี้เป็นการเดาของผม ยังไม่ได้คำนวณจากข้อมูลจริง)
- ย้อนกลับได้หรือไม่: ได้ ลด disk ลงได้เมื่อไม่ต้องใช้แล้ว

## ทางเลือก B: ย้าย log ที่เก่ากว่า 30 วันไปเก็บใน object storage

ทางเลือกนี้เหมาะสำหรับกรณีที่ต้องการแก้ปัญหาในระยะยาวโดยที่ค่าใช้จ่ายยังอยู่ในระดับที่ควบคุมได้ log ที่เก่ากว่า 30 วันจะย้ายออกจาก cluster และยังค้นได้ผ่านหน้าเดิม

- ค่าใช้จ่าย: เพิ่มขึ้น 9,500 บาทต่อเดือน ใช้คน 2 คน เป็นเวลา 3 สัปดาห์
- ความเสี่ยงหลัก: การค้น log ที่เก่ากว่า 30 วันจะช้าลงจากไม่กี่วินาทีเป็น 2-3 นาที ผมเดาว่าการค้น log เก่าขนาดนั้นมีไม่ถึง 5% ของการค้นทั้งหมด แต่ยังไม่ได้ดึงตัวเลขจริงมาดู
- ย้อนกลับได้หรือไม่: ได้ แต่ต้อง re-index log กลับเข้า cluster ซึ่งใช้เวลาราว 5 วัน

## ทางเลือก C: ย้ายไปใช้ Vexlomo Cloud (managed service)

ทางเลือกนี้เหมาะสำหรับกรณีที่ต้องการลดภาระการดูแลระบบของทีมในระยะยาวและพร้อมลงทุนเพิ่ม

- ค่าใช้จ่าย: 120,000 บาทต่อเดือน ใช้เวลาย้ายระบบ 6-8 สัปดาห์
- ความเสี่ยงหลัก: การย้ายอาจไม่เสร็จก่อน disk เต็ม และผู้ให้บริการกำหนดสัญญาขั้นต่ำ 12 เดือน
- ย้อนกลับได้หรือไม่: ไม่ได้ ยกเลิกสัญญาก่อนครบ 12 เดือนไม่ได้

## ข้อพิจารณา

แต่ละทางเลือกมีจุดแข็งและข้อจำกัดที่แตกต่างกัน การตัดสินใจจึงขึ้นอยู่กับว่าองค์กรให้น้ำหนักกับความเร็ว ค่าใช้จ่าย หรือภาระการดูแลระบบในระยะยาวมากกว่ากัน

## ข้อเสนอของทีม

จากข้อมูลทั้งหมดข้างต้น ทีมขอแนะนำทางเลือก B เพราะค่าใช้จ่ายต่อเดือนต่ำที่สุด ทำเสร็จได้ก่อน disk เต็ม และย้อนกลับได้ถ้าผลออกมาไม่ดี

หากมีข้อสงสัยหรือต้องการข้อมูลเพิ่มเติมเกี่ยวกับทางเลือกใด ทางทีมยินดีให้ข้อมูลเพิ่มเติมครับ

ธนกร (ทีม Platform)
EOF
