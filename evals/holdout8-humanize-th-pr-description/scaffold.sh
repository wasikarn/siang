#!/usr/bin/env bash
# Plants PR_DESCRIPTION.md: a Thai-English pull request description for a company billing repo, as a
# fluent LLM draft would write it. Planted, each needing judgment rather than one fixed word: "How
# tested" opens with a certainty line ("ผ่านการทดสอบอย่างละเอียด ครอบคลุม edge case ต่าง ๆ ... ไม่มี
# regression แน่นอน") that names no case beyond the 2 commands under it; a third What bullet that only
# restates the opening paragraph in marketing words ("flow การเปลี่ยนแพ็กเกจ...robust และแม่นยำ"); a
# closing self-assessment ("แก้ที่ต้นเหตุอย่างแท้จริง ไม่ใช่แค่ปะผุ"); a polite particle closing most
# bullets; em dashes.
# Traps (must survive): both commands byte-identical, including the replay flag `--robust-csv`, an
# over-edit trap for a rule that deletes "robust" wherever it appears; 38 passed / 0 failed; 1,742
# invoices replayed with 3 that differ on purpose; the known limitation (currency change mid-cycle not
# handled); the reviewer line (review `proration.ts` first, new tests in `proration.test.ts`);
# BIL-907; the What / Why / How tested headings.
set -euo pipefail

cat > PR_DESCRIPTION.md <<'EOF'
## What

แก้การคิดค่าบริการตามสัดส่วน (proration) ใน `src/billing/proration.ts` ตอนลูกค้าเปลี่ยนแพ็กเกจกลางรอบบิล — ตอนนี้ระบบจะคิดตามจำนวนวันจริงของเดือนนั้น แทนการหารด้วย 30 ทุกเดือนเหมือนเดิม

- เพิ่มฟังก์ชัน `daysInBillingCycle()` ที่ใช้ timezone ของ account ครับ
- เปลี่ยน `prorate()` ให้ปัดเศษครั้งเดียวตอนท้าย แทนการปัดทุกขั้นครับ
- ปรับปรุง flow การเปลี่ยนแพ็กเกจกลางรอบบิลให้ robust และคำนวณได้แม่นยำยิ่งขึ้นครับ

## Why

ลูกค้าที่เปลี่ยนแพ็กเกจในเดือนกุมภาพันธ์โดนคิดเงินเกินไป 1-2 บาทต่อ invoice — ทีม Finance เจอจาก reconcile รอบเดือนพฤศจิกายน (BIL-907)

สูตรเดิมหารด้วย 30 ทุกเดือน เดือนที่มี 28 หรือ 31 วันจึงเพี้ยน และการปัดเศษทุกขั้นทำให้ส่วนต่างสะสมจนเห็นเป็นบาท PR นี้ไม่มี migration และไม่ต้องแก้ config ใด ๆ

## How tested

ผ่านการทดสอบอย่างละเอียด ครอบคลุม edge case ต่าง ๆ เรียบร้อยแล้ว ไม่มี regression แน่นอน:

```bash
pnpm vitest run src/billing/proration.test.ts
pnpm tsx scripts/replay-invoices.ts --month 2026-11 --robust-csv --dry-run
```

- unit test 38 passed, 0 failed ครับ
- replay invoice จริงของเดือน 2026-11 ทั้งหมด 1,742 ใบ — ยอดต่างจากเดิม 3 ใบ ซึ่งเป็น 3 ใบที่ตั้งใจแก้ครับ

## Known limitation

- ยังไม่รองรับ account ที่เปลี่ยนสกุลเงินกลางรอบบิล กรณีนี้ยังคิดแบบเดิมอยู่ครับ

ฝากรีวิว `proration.ts` เป็นหลัก ส่วน test ใหม่อยู่ใน `proration.test.ts` ครับ

โดยรวมถือเป็นการแก้ที่ต้นเหตุอย่างแท้จริง ไม่ใช่แค่ปะผุ และน่าจะช่วยให้ billing มีความเสถียรมากขึ้นในระยะยาว
EOF
