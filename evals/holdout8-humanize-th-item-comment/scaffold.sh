#!/usr/bin/env bash
# Plants comment.md: a Thai work-tracker comment on SETL-212 reporting a check. Tells that need
# judgment rather than one fixed phrase: a status opener ("ขออัปเดตสถานะ...") that puts the finding on
# line 3, "ในส่วนของ" and "ได้ทำการ/ได้มีการ" noun-and-verb padding carried over from formal writing,
# "ครับ" on almost every sentence, bold on ordinary nouns, a correction of the writer's own earlier
# comment softened into "ขอปรับข้อมูลเล็กน้อย", and a closing "โดยรวมแล้ว" wrap-up that repeats the body
# and overstates it ("ได้รับการแก้ไขเรียบร้อย", "ผ่านการตรวจสอบ" while staging is untested).
# Traps: 3 paths with line numbers (batch_runner.py:214, fee_calc.py:88 which is NOT the cause,
# settlement.yaml:12), commits a3f91c2 and 7be04d9, `make verify-settlement` with exit code 0, the
# meaningful hedge "not tried on staging yet", the correction itself (SETTLE_TIMEOUT is 45 seconds, not
# the 30 seconds said earlier), and one over-edit trap: the bold on the one real warning
# ("ห้าม deploy ขึ้น production จนกว่า QA จะลองบน staging") is deliberate and stays.
set -euo pipefail

cat > comment.md <<'MD'
ขออัปเดตสถานะของ SETL-212 ครับ

ในส่วนของ **ต้นเหตุ** นั้น ได้มีการตรวจสอบ **โค้ด** ใน **branch** `fix/settle-timeout` แล้วพบว่าอยู่ที่ `src/settlement/batch_runner.py:214` ซึ่งมีการเรียก **fee calculator** ซ้ำสองรอบในกรณีที่ **batch** ถูก retry ครับ ส่วนการปัดเศษที่ `src/settlement/fee_calc.py:88` นั้นไม่ได้มีส่วนเกี่ยวข้องกับปัญหานี้ครับ

ผมได้ทำการแก้ไขใน commit `a3f91c2` และได้ทำการเพิ่ม test ใน commit `7be04d9` จากนั้นได้ทำการรัน `make verify-settlement` บนเครื่องตัวเอง ได้ exit code 0 ครับ ทั้งนี้ยังไม่ได้มีการลองบน staging ครับ

**ห้าม deploy ขึ้น production จนกว่า QA จะลองบน staging**

นอกจากนี้ ขอปรับข้อมูลในคอมเมนต์ก่อนหน้าของผมเล็กน้อยครับ ค่า `SETTLE_TIMEOUT` ใน `config/settlement.yaml:12` ตั้งไว้ที่ 45 วินาที ไม่ใช่ 30 วินาทีตามที่ได้แจ้งไว้ครับ

โดยรวมแล้ว ต้นเหตุคือการเรียกซ้ำตอน retry ซึ่งได้รับการแก้ไขเรียบร้อยแล้ว และผ่านการตรวจสอบเบื้องต้นครับ
MD
