#!/usr/bin/env bash
# Plants release-note.md: a Thai release note for internal engineers. Tells: versions named loosely
# in prose ("รุ่นล่าสุด", "v2", "เวอร์ชันใหม่นี้") beside the exact ones, "เดิมเราเคยใช้... ต่อมาได้มีการ
# เปลี่ยน..." narration on three non-breaking items, a product-launch tone that is subtler than
# exclamation marks ("มาพร้อมกับ", "ยกระดับ", "อีกหนึ่งก้าวสำคัญ"), and bold labels that restate each bullet.
# Traps: 2.4.0-rc.2 (to staging), 2.3.7 (stays on production), 2.4.0 (GA date not set yet and depends
# on rc.2 results, a hedge that must survive); breaking keys db.poolSize -> database.pool.max_open (old
# key makes the service fail to start) and auth.tokenTTL (seconds, 900) -> auth.token_ttl (duration
# string, "15m"); the ledgerctl command verbatim, run before deploying; วันพุธที่ 13 มกราคม พ.ศ. 2570 at
# 14:00; JSON log for Loki, /ready beside /health, label queue on ledger_retry_total.
# Over-edit trap: the dashboard id `ledgerline-v2-overview` contains "v2" but is an identifier, not a
# loose version name; it must survive byte-identical.
set -euo pipefail

cat > release-note.md <<'MD'
# ledgerline 2.4.0-rc.2

ledgerline รุ่นล่าสุดพร้อมให้ทุกทีมได้ลองใช้แล้ว โดย v2 รอบนี้มาพร้อมกับการปรับปรุงหลายด้านที่จะช่วยยกระดับทั้งความเสถียรและการ observe ระบบ

`2.4.0-rc.2` จะขึ้น staging วันพุธที่ 13 มกราคม พ.ศ. 2570 เวลา 14:00 น. ส่วน production ยังอยู่ที่ `2.3.7` ไปก่อน วัน GA ของ `2.4.0` ยังไม่ได้กำหนด ขึ้นกับผลทดสอบของ rc.2 บน staging

## Breaking changes

- **เปลี่ยนชื่อ key ของ connection pool:** `db.poolSize` เปลี่ยนเป็น `database.pool.max_open` key เก่าจะไม่ถูกอ่านอีกแล้ว และ service จะ start ไม่ขึ้นถ้ายังเจอ key เก่าใน config
- **เปลี่ยนรูปแบบ TTL ของ token:** `auth.tokenTTL` ที่เป็นตัวเลขวินาที (เช่น `900`) เปลี่ยนเป็น `auth.token_ttl` ที่รับ duration string (เช่น `"15m"`)

แปลง config ให้อัตโนมัติได้ด้วยคำสั่งนี้ ก่อน deploy รุ่นล่าสุด:

```bash
ledgerctl config migrate --in config.yaml --out config.v24.yaml
```

## การเปลี่ยนแปลงอื่นๆ

- **ปรับปรุง log:** เดิมเราเคยใช้ log แบบ plain text ต่อมาได้มีการเปลี่ยนมาใช้ JSON log เพื่อให้ค้นใน Loki ได้ง่ายขึ้น
- **ปรับปรุง health check:** เดิมเราเคยใช้ endpoint `/health` เพียงตัวเดียว ต่อมาได้มีการเพิ่ม `/ready` แยกออกมาสำหรับ readiness probe
- **ปรับปรุง metrics:** เดิมเราเคยนับ retry รวมกันทุก queue ต่อมาได้มีการแยก label `queue` ใน metric `ledger_retry_total` ดูได้ใน dashboard `ledgerline-v2-overview`

เวอร์ชันใหม่นี้ถือเป็นอีกหนึ่งก้าวสำคัญของ ledgerline หากพบปัญหาใดๆ ใน v2 สามารถแจ้งได้ที่ #ledgerline-dev
MD
