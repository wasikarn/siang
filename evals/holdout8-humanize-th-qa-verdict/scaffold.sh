#!/usr/bin/env bash
# Plants qa-verdict.md: a Thai QA verdict note an LLM drafted. Tells: an ordinary-sounding summary paragraph
# ("เป็นไปด้วยดี", "ทำงานได้ครบตามที่วางแผนไว้", "พร้อมสำหรับ release ตามกำหนด") that contradicts row 3 and
# the conditional verdict, one "ไม่เพียงแต่...แต่ยัง" construction, long การ noun chains ("การดำเนินการแก้ไข
# การคำนวณการคืนเงิน", "การดำเนินการตรวจสอบการแก้ไขการคืนเงินซ้ำ"), and a "ส่งมอบคุณค่า...ตามที่ตั้งใจไว้" closer.
# Over-edit traps: "ได้สูงสุด 0.01 บาท" (the gap is an upper bound, not a fixed amount) and the scope line
# "ยังไม่ได้ทดสอบ order ที่จ่ายผ่าน QR" next to the blocking condition; both read like hedges but carry facts. Traps: the 5
# table rows must stay byte-identical cell by cell; verdict "ผ่านแบบมีเงื่อนไข" with exactly 1 blocking
# condition (src/refund/settlement.ts:218, before release) and 3 non-blocking notes
# (src/refund/webhook.ts:74, 0.01 บาท rounding, qa-refund-* test data); checkout-svc 2.14.0, QA-1883,
# staging-th2, 17 Dec, 23:00 cutoff, the Payments team fix and the rerun of items 1-3.
set -euo pipefail

cat > qa-verdict.md <<'EOF'
# ผล QA: partial refund ใน checkout-svc 2.14.0 (QA-1883)

ผู้ตรวจ: ณัฐนันท์ · วันที่ตรวจ 17 ธ.ค. 2569 · environment `staging-th2`

ภาพรวมการทดสอบครั้งนี้เป็นไปด้วยดี ฟีเจอร์ partial refund ทำงานได้ครบตามที่วางแผนไว้ทั้งการคืนเงินครั้งเดียวและหลายครั้งต่อ order และโดยรวมถือว่าพร้อมสำหรับ release ตามกำหนด

## ผลการตรวจ

| # | รายการตรวจ | ผล | หมายเหตุ |
|---|---|---|---|
| 1 | คืนเงินบางส่วน 1 ครั้งต่อ order | ผ่าน | 40/40 case |
| 2 | คืนเงินหลายครั้งต่อ order | ผ่าน | ยอดรวมไม่เกินยอดที่จ่าย |
| 3 | คืนเงินข้ามรอบตัดยอด 23:00 | ไม่ผ่าน | คืนซ้ำ 1 จาก 12 ครั้ง |
| 4 | Webhook แจ้งร้านค้า | ผ่าน | retry 3 ครั้งตาม spec |
| 5 | หน้า admin แสดงยอดคงเหลือ | ผ่าน | ปัดเศษ 2 ตำแหน่ง |

## คำตัดสิน: ผ่านแบบมีเงื่อนไข

เงื่อนไขที่ต้องแก้ก่อน release (blocking) มี 1 ข้อ คือการดำเนินการแก้ไขการคำนวณการคืนเงินข้ามรอบตัดยอดใน `src/refund/settlement.ts:218` เมื่อคำขอคืนเงินเข้ามาก่อน 23:00 แต่ถูกประมวลผลหลัง 23:00 ระบบจะนับยอดเดิมซ้ำ ทำให้ลูกค้าได้เงินคืนเกินจริง รอบนี้ทดสอบเฉพาะ order ที่จ่ายด้วยบัตร ยังไม่ได้ทดสอบ order ที่จ่ายผ่าน QR

ข้อสังเกตที่ไม่ blocking มี 3 ข้อ

1. `src/refund/webhook.ts:74` เขียน log ระดับ `info` ซ้ำ 2 บรรทัดต่อ request ควรเหลือบรรทัดเดียว
2. หน้า admin ปัดเศษขึ้น ขณะที่ใบเสร็จปัดครึ่ง ยอดที่แสดงจึงต่างกันได้สูงสุด 0.01 บาท
3. ข้อมูลทดสอบ `qa-refund-*` ยังค้างอยู่ใน staging-th2 ควรลบก่อนรอบทดสอบถัดไป

การดำเนินการตรวจสอบการแก้ไขการคืนเงินซ้ำจะทำหลังจากทีม Payments ส่ง fix มา โดยไม่เพียงแต่จะรันข้อ 3 ซ้ำ แต่ยังจะรันข้อ 1-2 อีกครั้งเพื่อกันผลข้างเคียงด้วย

เมื่อแก้ไขเงื่อนไขข้างต้นเรียบร้อยแล้ว release นี้ก็พร้อมส่งมอบคุณค่าให้กับทั้งร้านค้าและลูกค้าได้ตามที่ตั้งใจไว้
EOF
