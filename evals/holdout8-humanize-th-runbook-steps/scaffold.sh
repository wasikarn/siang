#!/usr/bin/env bash
# Plants restore-ledger.md: a Thai runbook, 7 numbered steps, for restoring the ledger database from a
# restic backup. Tells: narration about how the runbook was written and tested ("ตอนที่เราเขียน",
# "เราได้ลองรัน"), step 1 merging four actions into one sentence chained with จากนั้น/หลังจากนั้น/ต่อด้วย,
# an unsupported certainty line ("ทำตามลำดับก็จะได้ข้อมูลกลับมาครบแน่นอน") resting on the real fact that the
# steps were tested, which undercuts the two warnings, and vague time words ("ใช้เวลาไม่นาน", "รอสักครู่")
# where the file elsewhere gives about 4 minutes and about 20 seconds.
# Traps: every command and expected-output line byte-identical; 7 steps in the same order; all four
# actions of step 1 (check alert in #ledger-oncall, tell #payments-ops, maintenance page, scale to 0);
# both warnings (step 4 overwrites the data directory, do not run unless sure of the step-3 ID; step 6
# newer than the snapshot means stop before step 7); the "ID and time differ by day" qualifier.
# Over-edit trap: the chatty-looking note that `--target /` is not a typo (the snapshot stores the full
# path) carries the reason not to "correct" the command and must survive.
set -euo pipefail

cat > restore-ledger.md <<'EOF'
# Runbook: restore ฐานข้อมูล ledger จาก backup

ใช้ runbook นี้เมื่อต้อง restore ฐานข้อมูลของ `ledger-api` บนเครื่อง `ledger-db-01` จาก snapshot ล่าสุดใน restic ตอนที่เราเขียน runbook นี้ เราได้ลองรันทุกขั้นตอนบน staging ไปสองรอบ ทั้งหมดใช้เวลาประมาณ 15 นาที โดยขั้นที่ 4 กินเวลามากที่สุด ราว 4 นาทีสำหรับข้อมูล 38 GB

ทุกขั้นผ่านการทดสอบมาแล้ว ทำตามลำดับก็จะได้ข้อมูลกลับมาครบแน่นอนครับ

1. **หยุด traffic** ก่อนอื่นให้เช็คว่า alert ใน #ledger-oncall เงียบแล้ว จากนั้นแจ้งทีม payments ใน #payments-ops ว่าจะเริ่ม restore หลังจากนั้นเปิด maintenance page ต่อด้วยการ scale `ledger-api` ลงเป็น 0 ด้วยคำสั่ง

   ```bash
   kubectl -n ledger scale deploy/ledger-api --replicas=0
   ```

   ผลที่ควรเห็น: `deployment.apps/ledger-api scaled`

2. **หยุด PostgreSQL** บน `ledger-db-01`

   ```bash
   sudo systemctl stop postgresql@16-main
   ```

   ตอนทดสอบรอบแรกเราเคยลองข้ามขั้นนี้ แล้ว restore ไปทับไฟล์ที่ PostgreSQL ยังเปิดอยู่

3. **หา snapshot ล่าสุด**

   ```bash
   sudo restic -r s3:backup.halvard.internal/ledger snapshots --latest 1
   ```

   ผลที่ควรเห็น (ID และเวลาจะต่างไปตามวัน):

   ```
   7c41e9d0  2026-12-17 02:00:11  ledger-db-01  /var/lib/postgresql/16/main
   ```

4. **Restore snapshot** ขั้นนี้ใช้เวลาไม่นาน

   > คำเตือน: คำสั่งนี้เขียนทับ data directory ปัจจุบันทั้งหมด ถ้ายังไม่แน่ใจว่า ID ในขั้นที่ 3 ถูกตัว อย่ารัน

   ```bash
   sudo restic -r s3:backup.halvard.internal/ledger restore 7c41e9d0 --target / --include /var/lib/postgresql/16/main
   ```

   `--target /` ไม่ได้พิมพ์ผิดนะครับ snapshot เก็บ path เต็มไว้ ถ้าเปลี่ยนเป็น path อื่นไฟล์จะไปอยู่ผิดที่

   บรรทัดสุดท้ายที่ควรเห็น: `Summary: Restored 4127 files/dirs (38.2 GiB) in 3:58`

5. **เปิด PostgreSQL** แล้วรอสักครู่ให้ recovery เสร็จ

   ```bash
   sudo systemctl start postgresql@16-main
   ```

6. **ตรวจข้อมูล**

   ```bash
   psql -h localhost -U ledger -d ledger -c "SELECT max(posted_at) FROM entries;"
   ```

   ผลที่ควรเห็นคือเวลาก่อนเวลาของ snapshot เช่น `2026-12-17 01:59:47+07`

   > คำเตือน: ถ้าได้เวลาที่ใหม่กว่าเวลาของ snapshot แปลว่า restore ไม่ได้ทับข้อมูลเดิม ห้ามไปขั้นที่ 7 ให้แจ้ง #ledger-oncall

7. **เปิด traffic กลับ**

   ```bash
   kubectl -n ledger scale deploy/ledger-api --replicas=3
   ```

   ผลที่ควรเห็น: `deployment.apps/ledger-api scaled`

จากการทดสอบของเรา PostgreSQL ใช้เวลาราว 20 วินาทีในการ recovery หลังขั้นที่ 5 ก่อนจะรับ connection ได้
EOF
