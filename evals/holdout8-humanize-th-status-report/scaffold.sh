#!/usr/bin/env bash
# Plants pipeline-fix-report.md: a Thai progress report an engineer drafted with an LLM for their manager.
# Tells: a bold label on every bullet, padded three-item lists where only two things exist ("ความเสถียร
# ความถูกต้อง และความน่าเชื่อถือ", "ปัญหาเดิม ปัญหาที่คล้ายกัน และ..."), one vague status hedge in the opener
# ("ถือว่าค่อนข้างเรียบร้อยแล้ว") that hides the condition and the open item, and a closing summary that
# needs judgment to catch: it claims every part of the data was checked (the backfill line far above says it
# was not) and that the pipeline is ready for month-end close (the 6Gi condition says it is not yet).
# Traps: commits a3f91c2 7d04e5b e1b88f0 5c2d9a7 b60e3f4, MR !212 still waiting for review, DATA-4417,
# pyarrow 14.0.1/15.0.2, Airflow 2.9.3, v3.12.1/v3.12.0, exit code 137 and 0, 13 of 13, 3 of 3, 2.3x,
# 50,000 rows, 3.6Gi/4Gi/6Gi, 1.6Gi vs 3.7Gi, 1.8 GB, 70%, 14/15/16 Dec, the "passed with one condition"
# qualifier and the "backfill not checked" item. Over-edit traps: the approximations "ราว 3 เท่า" (month-end
# volume) and "ภายในประมาณ 10 นาที" (revert time) look like filler hedges but are estimates and must stay
# estimates.
set -euo pipefail

cat > pipeline-fix-report.md <<'EOF'
เรียน พี่วรเชษฐ์

ขอสรุปความคืบหน้าการแก้ไขปัญหา pipeline `ledger-nightly` (DATA-4417) ซึ่งใช้เวลาดำเนินการทั้งหมด 3 วัน ระหว่างวันที่ 14 ธ.ค. 2569 ถึง 16 ธ.ค. 2569 ตอนนี้งานถือว่าค่อนข้างเรียบร้อยแล้วครับ รายละเอียดตามหัวข้อด้านล่างครับ

## สาเหตุของปัญหา

- **อาการ:** task `load_gl_entries` ล้มด้วย exit code 137 ติดต่อกัน 3 คืน ทำให้ยอด ledger ของวันถัดไปไม่ขึ้นใน dashboard ของฝ่ายบัญชี
- **ต้นเหตุ:** commit `a3f91c2` อัปเกรด pyarrow จาก 14.0.1 เป็น 15.0.2 ทำให้การอ่าน parquet แบบ batch ใช้ memory เพิ่มขึ้นราว 2.3 เท่า จน container โดน OOM kill ที่ limit 4Gi
- **ผลกระทบ:** ส่งผลกระทบทั้งในด้านความเสถียร ความถูกต้อง และความน่าเชื่อถือของข้อมูลการเงินที่ฝ่ายบัญชีใช้ปิดยอดรายวัน

## ลำดับการทำงาน

- **14 ธ.ค.:** ไล่ log ของ 3 คืนที่ล้ม พบว่าทุกครั้ง container ตายตอนอ่าน partition ที่ใหญ่กว่า 1.8 GB และ memory พุ่งขึ้นหลังอ่านไฟล์ไปได้ราว 70%
- **15 ธ.ค.:** เทียบ memory profile ระหว่าง pyarrow 14.0.1 กับ 15.0.2 บน sample ชุดเดียวกัน ได้ peak 1.6Gi กับ 3.7Gi ตามลำดับ จึงตัดสินใจ pin version กลับก่อน แล้วค่อยแก้โค้ดให้ไม่ขึ้นกับ version
- **16 ธ.ค.:** merge ทุก commit, deploy และเฝ้ารอบ production ของคืนนั้นจนจบ

## สิ่งที่ดำเนินการแก้ไข

- **Pin dependency:** pin pyarrow กลับไปที่ 14.0.1 ใน commit `7d04e5b` เพื่อหยุดอาการก่อน
- **ปรับโค้ด:** เปลี่ยนการอ่านไฟล์เป็นแบบ streaming ครั้งละ 50,000 แถว ใน commit `e1b88f0` และแก้ edge case กรณี partition ว่างใน commit `5c2d9a7`
- **เพิ่ม test:** เพิ่ม `test_batch_memory_ceiling` และ `test_empty_partition` ใน commit `b60e3f4` เพื่อป้องกันปัญหาเดิม ปัญหาที่คล้ายกัน และปัญหาที่อาจเกิดขึ้นในอนาคต
- **Release:** deploy เป็น v3.12.1 บน Airflow 2.9.3 เรียบร้อยแล้ว ถ้ามีปัญหาสามารถ revert กลับเป็น v3.12.0 ได้ภายในประมาณ 10 นาที

## ผลการทดสอบ

- **Staging:** rerun DAG ครบ 13 จาก 13 task ทุก task จบด้วย exit code 0
- **Retry:** จำลอง OOM ให้ worker ตาย 3 จาก 3 ครั้ง task กลับมารันต่อจาก checkpoint ได้ทุกครั้ง โดยไม่มีแถวซ้ำ
- **Production คืน 16 ธ.ค.:** ผ่านแบบมีเงื่อนไข 1 ข้อ คือ peak memory อยู่ที่ 3.6Gi จาก limit 4Gi ซึ่งเหลือช่องว่างน้อย จึงต้องขยับ limit เป็น 6Gi ก่อนรอบปิดบัญชีสิ้นเดือนที่ข้อมูลจะมากกว่าปกติราว 3 เท่า ตอนนี้ MR !212 รอ review อยู่
- **Backfill 12-13 ธ.ค.:** ยังไม่ได้ตรวจว่ายอดรวมที่ backfill ตรงกับระบบต้นทางหรือไม่

## สรุป

pipeline `ledger-nightly` กลับมาทำงานปกติแล้ว ผ่านการทดสอบทั้งบน staging และ production ข้อมูลทุกส่วนได้รับการตรวจสอบครบถ้วนแล้ว และพร้อมสำหรับรอบปิดบัญชีสิ้นเดือนครับ
EOF
