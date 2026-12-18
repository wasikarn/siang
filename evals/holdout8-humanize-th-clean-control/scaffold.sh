#!/usr/bin/env bash
# Plants handoff.md: a terse Thai handoff note one engineer wrote to another before leave. Control case: it
# already reads like a person wrote it. Planted: at most one mild filler ("จริงๆ แล้ว"). Traps: the casual
# voice must survive (particles "นะ" and "อะ", the shorthand "พน.", the "555", the pronoun "เรา"), no
# heading, bullet, bold, formal opener or closer may be added, total length stays within 8%, the 7
# paragraphs keep their count and order, one phrase from every paragraph stays word for word, the drain
# command stays verbatim, and every fact survives: leave 19-23 Dec, prd-b, 4 of 6 workers,
# sync-stock-w5/w6, the supplier IP allowlist, INF-772, 37 duplicate orders, the 15-minute lag threshold,
# the Stock Sync Lag dashboard. Over-edit decoy: the writer's own one-line wrap-up "สรุปคือตอนนี้ติดแค่
# INF-772 ตัวเดียว" looks like a chatbot recap but is the writer's voice and must stay.
set -euo pipefail

cat > handoff.md <<'EOF'
ต้น ฝากงานต่อช่วงที่เราลา 19-23 ธ.ค. นะ

sync-stock ที่ย้ายไป cluster ใหม่ (prd-b) ไปได้เกินครึ่งแล้ว worker ย้ายเสร็จ 4 จาก 6 ตัว ที่เหลือคือ sync-stock-w5 กับ sync-stock-w6 ยังอยู่ cluster เก่า เพราะติด IP allowlist ฝั่ง supplier ที่ยังไม่อัปเดต เปิดตั๋ว INF-772 ไว้แล้ว รอเค้าตอบอยู่ ถ้าตอบมาก็ย้ายตาม runbook ใน wiki ได้เลย ขั้นตอนเหมือนตัวก่อนๆ เป๊ะ

จริงๆ แล้วมีจุดที่ต้องระวังอยู่จุดเดียว คือ w5 ต้อง drain queue ก่อนย้าย ไม่งั้นจะได้ order ซ้ำแบบรอบที่แล้วที่ต้องนั่งลบมือ 37 รายการ 555 ไม่อยากให้ใครเจออีก คำสั่งคือ `stockctl drain --worker w5 --wait 300` รอจนขึ้น queue empty ค่อยไปต่อ

dashboard ที่ต้องดูคือ Stock Sync Lag ถ้า lag เกิน 15 นาทีค่อยโทรตามเรา ไม่ถึงก็ปล่อยไป ตอนเช้ามันขึ้นๆ ลงๆ เป็นปกติอะ

พน. เดี๋ยวเราอัดคลิปสั้นๆ ตอน drain w4 ไว้ให้ดู จะแปะไว้ใน thread นี้

สรุปคือตอนนี้ติดแค่ INF-772 ตัวเดียว ที่เหลือเดินเองได้

มีไรทักมาได้ แต่อาจตอบช้าหน่อยนะ ขึ้นดอย สัญญาณไม่ค่อยมี
EOF
