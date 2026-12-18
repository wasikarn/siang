#!/usr/bin/env bash
# Plants infra-request.md: a Thai chat message an LLM drafted for an engineer asking another team (Platform
# Infra, who have never heard of the project) for a server. Tells: a letter-style frame ("เรียน...",
# "ขอเรียนแจ้ง"), the actual ask (one production server) buried in the third paragraph after background,
# "ครับ" on every sentence and mid-sentence before "และ"/"ซึ่ง", the project's internal name Lantern and two
# tool nicknames (Tuktuk, Pigeon) used bare at first mention and explained only deep in the questions, and
# conditions hung after a question ("...ได้หรือไม่ ในกรณีที่ยังมี resource เหลือครับ", "...ได้ไหมครับ หากไม่
# ขัดกับ policy ของทีมครับ"). Traps: the 8 Jan 2570 date is the writer's own proposal and must stay marked
# as one; 6 numbered questions; 4 vCPU / 16 GB / 200 GB; host sms-gw.example-retail.internal port 443;
# Tuktuk needs ssh and pulls the image itself; 40 GB, daily backup kept 14 days; 08:00-21:00; sender
# กฤตภาส, Store Apps. Over-edit trap: "เป็น SSD ถ้าเป็นไปได้" is a trailing condition that reads as English
# word order but is normal Thai and carries meaning (SSD is a preference, not a requirement); it must stay
# a preference.
set -euo pipefail

cat > infra-request.md <<'EOF'
เรียนทีม Platform Infra ครับ

ผมกฤตภาส จากทีม Store Apps ครับ ขอเรียนแจ้งว่าตอนนี้ Lantern รันอยู่บนเครื่อง dev ของทีมผ่าน Tuktuk ครับ และต้องยิงไปหา Pigeon ได้ด้วยครับ ทางทีมวางแผนจะนำ Lantern ขึ้น production ครับ

กำหนดการขึ้นระบบคือวันที่ 8 ม.ค. 2570 ครับ ซึ่งเป็นวันที่ผมเสนอเอง ยังไม่ได้ตกลงกับใครครับ ด้วยเหตุนี้จึงมีความจำเป็นต้องขอ server 1 เครื่องจากทีม Infra ครับ

จึงขอสอบถาม 6 ข้อดังนี้ครับ

1. ต้องการ VM ขนาด 4 vCPU / 16 GB RAM / disk 200 GB ครับ เป็น SSD ถ้าเป็นไปได้ครับ ทีม Infra จัดให้ได้หรือไม่ ในกรณีที่ยังมี resource เหลือครับ
2. Pigeon คือ service ส่ง SMS แจ้งลูกค้าของเรา อยู่ที่ `sms-gw.example-retail.internal` port 443 ครับ ต้องขอเปิด firewall ผ่านช่องทางไหนครับ
3. Tuktuk เป็น script deploy ของทีมที่ ssh เข้าเครื่องแล้ว pull image เองครับ ใช้กับเครื่องของ Infra ได้ไหมครับ หากไม่ขัดกับ policy ของทีมครับ
4. Database เป็น PostgreSQL ขนาดราว 40 GB ครับ ต้องการ backup วันละครั้งและเก็บไว้ 14 วันครับ ทีม Infra ดูแลส่วนนี้ให้ได้ไหมครับ
5. Lantern เป็นระบบจองคิวรับสินค้าหน้าสาขาที่ลูกค้าใช้ช่วง 08:00-21:00 ครับ ถ้าเครื่องมีปัญหานอกเวลาทำการ ใครเป็นคน on-call ครับ
6. ถ้าวันที่ 8 ม.ค. ไม่ทัน ปกติการขอ server แบบนี้ใช้ lead time กี่วันครับ

ขอบคุณครับ
EOF
