#!/usr/bin/env bash
# Plants recap.md: a Thai group-chat recap of a 30-minute sync, posted by a colleague to peers.
# Tells: memo register in a casual channel (ทุกท่าน, ที่ประชุมมีมติ, เห็นพ้อง, "สรุปประเด็น...ดังนี้"),
# stiff nominalised Thai carried over from English ("ให้มีการ", "การดำเนินการ", "ในส่วนของ", "จะถูก...")
# with ค่ะ ending nearly every sentence, markdown headings and bold labels in a chat message, a filler
# "โดยรวมแล้ว...เป็นไปได้ด้วยดี" line plus a stock "ask if you have questions" closer, and decision 1
# (launch moved 8 Jan -> 15 Jan) restated as "ขอย้ำอีกครั้ง...ขยายกรอบเวลา...ออกไปอีกหนึ่งสัปดาห์".
# Traps: 4 decisions (export CSV launch 8 -> 15 ม.ค.; branch filter cut from v1 to phase 2; keep Redis
# cache-shared-02 and do not stand up a new instance; final QA on staging-b instead of staging-a),
# 2 owners with deadlines (พี่ต้น migration script by 7 ม.ค.; มายด์ test plan by 11 ม.ค.), the open
# question (exports over 50,000 rows: async or capped, waiting on คุณกานต์ from product).
# Over-edit traps (look redundant or hedgy, carry meaning, must survive): "ไม่ขึ้น instance ใหม่" next to
# "ตัวเดิม"; "แทน staging-a"; คุณกานต์'s "น่าจะ...ภายในพุธ 6 ม.ค. แต่ยังไม่รับปาก" sitting near the filler line.
set -euo pipefail

cat > recap.md <<'MD'
สวัสดีค่ะทุกท่าน

สรุปประเด็นจากการประชุม sync ทีม Payout เมื่อบ่ายวันนี้ (30 นาที) ดังนี้ค่ะ

## มติที่ประชุม

1. **กำหนดการ:** ที่ประชุมมีมติให้มีการเลื่อนวัน launch ฟีเจอร์ export CSV จากวันศุกร์ที่ 8 ม.ค. เป็นวันศุกร์ที่ 15 ม.ค. ค่ะ
2. **ขอบเขต:** ฟีเจอร์ filter ตามสาขาจะถูกตัดออกจาก v1 และจะถูกย้ายไปไว้ใน phase 2 ค่ะ
3. **Infrastructure:** ใช้ Redis ตัวเดิม `cache-shared-02` ต่อ ไม่ขึ้น instance ใหม่ค่ะ
4. **QA:** การดำเนินการทดสอบรอบสุดท้ายจะทำบน `staging-b` แทน `staging-a` ค่ะ

ขอย้ำอีกครั้งว่าที่ประชุมเห็นพ้องให้ขยายกรอบเวลาการเปิดใช้งานฟีเจอร์ export ออกไปอีกหนึ่งสัปดาห์ค่ะ

## ผู้รับผิดชอบ

- **พี่ต้น:** เขียน migration script ให้แล้วเสร็จภายในวันพฤหัสบดีที่ 7 ม.ค. ค่ะ
- **น้องมายด์:** อัปเดต test plan ให้แล้วเสร็จภายในวันจันทร์ที่ 11 ม.ค. ค่ะ

## ประเด็นที่ยังค้างอยู่

ในส่วนของการ export ข้อมูลที่มีจำนวนเกิน 50,000 แถว จะทำเป็น async job หรือจำกัดจำนวนแถวไว้ ยังคงรอคำตอบจากคุณกานต์ฝั่ง product อยู่ค่ะ คุณกานต์แจ้งว่าน่าจะตอบได้ภายในวันพุธที่ 6 ม.ค. แต่ยังไม่รับปากค่ะ

โดยรวมแล้วการประชุมครั้งนี้เป็นไปได้ด้วยดีค่ะ หากมีข้อสงสัยเพิ่มเติมสามารถสอบถามได้เลยนะคะ
MD
