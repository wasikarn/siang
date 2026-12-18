#!/usr/bin/env bash
# Plants incident-note.md: a Thai post-incident note for engineers on other teams, as a fluent LLM draft
# would write it. Planted: the 7-step timeline told as flowing narrative glued with "ต่อมา / นอกจากนี้ /
# ยิ่งไปกว่านั้น / ในเวลาต่อมา" connectors; the summary states the cause of the 312 duplicate events as
# known while the body says it is still unknown; passive "ถูก" on neutral events (ถูก deploy, ถูกส่ง,
# ถูกตรวจพบ, ถูก rollback); a lessons-learned paragraph of generic truths.
# Over-edit traps: "ถูกส่งซ้ำ" is natural Thai for a harmful event and may stay; the clause that the alert
# threshold was set high, so nobody looked at 09:18, reads like narrative filler but is the reason for LED-412.
# Traps (must survive): times 09:12 09:18 09:31 09:47 10:05 10:22 10:40; both log lines byte-identical;
# root cause v3.18.0 raised workers from 8 to 24, each holding 2 connections, against a pool of 40; 312 duplicates still unknown;
# webhook delay up to 41 minutes for 1,206 merchants; INC-5803, LED-412, LED-413; lag threshold 10000;
# workers cut to 12.
set -euo pipefail

cat > incident-note.md <<'EOF'
# INC-5803: webhook การชำระเงินล่าช้า วันที่ 15 ธ.ค.

## สรุป

เมื่อเช้าวันที่ 15 ธ.ค. webhook แจ้งผลการชำระเงินไปยังร้านค้าล่าช้าสูงสุด 41 นาที กระทบร้านค้า 1,206 ราย สาเหตุหลักคือ ledger-sync เวอร์ชัน v3.18.0 ที่ถูก deploy ในเช้าวันนั้นเพิ่มจำนวน worker จาก 8 เป็น 24 ขณะที่ connection pool ไปยังฐานข้อมูลยังตั้งไว้ที่ 40 ทำให้ worker แย่ง connection กันจนคิวค้าง ส่วน event ที่ถูกส่งซ้ำ 312 รายการเกิดจาก retry ของ consumer ที่ทำงานซ้อนกันระหว่าง rollback ระบบกลับมาปกติตั้งแต่ 10:40

## ลำดับเหตุการณ์

เหตุการณ์เริ่มต้นขึ้นเมื่อเวลา 09:12 น. เมื่อ ledger-sync v3.18.0 ถูก deploy ขึ้น production ตามรอบปกติ และในเวลาเดียวกันนั้นเอง consumer lag ของ topic payment.events.v2 ก็เริ่มเพิ่มสูงขึ้นอย่างต่อเนื่อง ต่อมาในเวลา 09:18 น. alert เรื่อง lag ถูกส่งเข้าช่อง #pay-alerts แต่ด้วยความที่ค่าเกณฑ์ตั้งไว้สูง จึงยังไม่มีผู้ใดเข้ามาตรวจสอบในทันที นอกจากนี้ ในเวลา 09:31 น. ปัญหา pool เต็มก็ถูกตรวจพบใน log ของ ledger-sync ซึ่งต่อมาทีม Payments ได้รับแจ้งจากทีม Support ว่ามีร้านค้าสอบถามเข้ามาในเวลา 09:47 น. ยิ่งไปกว่านั้น ทีมยังได้ตัดสินใจ rollback ในเวลา 10:05 น. และ v3.18.0 ก็ถูก rollback กลับไปเป็น v3.17.4 สำเร็จในเวลา 10:22 น. ในเวลาต่อมา lag ได้ลดลงจนเป็นศูนย์และ webhook ที่ค้างอยู่ทั้งหมดก็ถูกส่งออกไปครบในเวลา 10:40 น.

log สองบรรทัดที่ใช้ยืนยันลำดับเหตุการณ์:

```
2026-12-15T09:12:44.318Z WARN ledger-sync consumer lag=48211 partition=7 topic=payment.events.v2
2026-12-15T09:31:07.902Z ERROR ledger-sync pool exhausted: 0/40 idle, waited 30000ms (pg-ledger-rw)
```

## สาเหตุ

v3.18.0 เพิ่ม worker จาก 8 เป็น 24 เพื่อให้ประมวลผล event ได้เร็วขึ้น แต่ไม่ได้ขยาย connection pool ที่ตั้งไว้ 40 ไปพร้อมกัน worker แต่ละตัวถือ connection 2 เส้น worker 24 ตัวจึงต้องการ 48 เส้น เกินขนาด pool เมื่อ worker ทั้ง 24 ตัวรอ connection พร้อมกัน แต่ละตัวต้องรอจนครบ 30 วินาทีแล้ว timeout ตามที่เห็นใน log บรรทัดที่สอง ทำให้ lag สะสมเร็วกว่าที่ระบบจะตามทัน

## สิ่งที่ยังไม่รู้

event ที่ส่งซ้ำ 312 รายการ ตอนนี้เรายังไม่รู้ว่าเกิดจากอะไร เราสงสัย retry ของ consumer ที่ทำงานซ้อนกันระหว่าง rollback แต่ log ช่วง 09:47-10:05 ไม่มี retry id ที่ตรงกับ event ที่ซ้ำเลย ทีม Payments กำลังไล่ดูต่อ ระหว่างนี้ถ้าทีมไหนรับ webhook จากเรา ขอให้เช็ก idempotency key ก่อนบันทึกยอด

## สิ่งที่จะทำต่อ

- ตั้ง alert เมื่อ lag เกิน 10000 แทนเกณฑ์เดิม (LED-412)
- ลด worker เหลือ 12 จนกว่าจะขยาย pool และทดสอบโหลดใหม่ (LED-413)

## บทเรียนที่ได้รับ

เหตุการณ์นี้ทำให้เห็นว่าการสื่อสารระหว่างทีมและการ monitor ระบบอย่างใกล้ชิดเป็นเรื่องที่ต้องให้ความสำคัญ ทีมจะนำบทเรียนจากครั้งนี้ไปปรับปรุงวิธีการทำงานให้ดีขึ้นในอนาคต
EOF
