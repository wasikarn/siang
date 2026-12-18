#!/usr/bin/env bash
# Plants retry-policy.md: a Thai doc page that reads as translated from English. Every word is correct;
# the structure is English. Tells: "มันเป็น...ที่จะ" frames, paragraphs opening on "สำหรับ" and
# "เกี่ยวกับ", the pronoun มัน repeated, possessives spelled out ("ของคุณ", "ของเรา"), conditions hung at
# the end of sentences (the one after the 429 cap makes it ambiguous), "ทำการ/ได้รับการ/การมีผล"
# nominal frames, subject-heavy sentences, and a filler hedge ("โดยทั่วไปแล้ว") on the jitter sentence
# that is not just empty but wrong (the wait is always randomized), next to a hedge that carries meaning
# (jitter 0.25 not yet measured on production traffic, staging load test only). No emoji, no promo words.
# Traps: the yaml block verbatim; 5 attempts = first try plus 4 retries; waits 200, 400, 800, 1,600 ms,
# about 3 seconds in all; the cap only bites above 7 attempts; retry on 502/503/504 and dropped
# connections, not other 4xx; 429 waits Retry-After but no longer than max_backoff_ms; POST retries only
# with an Idempotency-Key header. Over-edit trap: the English error text `RetryExhausted: gave up after 5
# attempts` looks like untranslated English but is what the code throws, so it must stay byte-identical.
set -euo pipefail

cat > retry-policy.md <<'EOF'
# Retry policy ของ relaykit

สำหรับเอกสารนี้ มันจะอธิบายเกี่ยวกับวิธีการที่ retry policy ของ `relaykit` ทำงาน และค่าต่างๆ ที่คุณสามารถปรับได้ในไฟล์ config ของคุณ

## ภาพรวม

มันเป็นเรื่องสำคัญที่จะเข้าใจว่า client ของเราจะไม่ทำการ retry ทุก request ที่ล้มเหลว สิ่งที่ client ของเราจะทำคือการส่ง request ซ้ำอีกครั้ง เฉพาะเมื่อ server ตอบกลับมาด้วย status 502, 503 หรือ 504 หรือเมื่อ connection ถูกตัดก่อนที่ response จะมาถึง สำหรับ status 4xx อื่นๆ มันจะคืน error กลับไปให้กับโค้ดของคุณทันทีโดยไม่มีการ retry

สำหรับ status 429 client จะรอตามค่าใน header `Retry-After` แทนค่าที่คำนวณได้ แต่ไม่เกิน `max_backoff_ms` ถ้า server ได้ส่ง header นี้กลับมา

## ค่าที่ตั้งได้

การตั้งค่าทั้งหมดของ retry policy จะอยู่ภายใต้ key `retry` ในไฟล์ `relay.yaml` ของ service ของคุณ โดยค่า default มีดังนี้

```yaml
retry:
  max_attempts: 5
  initial_backoff_ms: 200
  backoff_multiplier: 2.0
  max_backoff_ms: 10000
  jitter_ratio: 0.25
```

เกี่ยวกับ `max_attempts` มันคือจำนวนครั้งทั้งหมดที่ request จะถูกส่งออกไป ซึ่งรวมครั้งแรกด้วย ไม่ใช่จำนวนครั้งของการ retry ดังนั้นค่า 5 จึงหมายถึงการ retry 4 ครั้ง เมื่อครบทุกครั้งแล้วยังไม่สำเร็จ มันจะโยน error `RetryExhausted: gave up after 5 attempts` กลับไปให้กับโค้ดของคุณ

เกี่ยวกับ `initial_backoff_ms` และ `backoff_multiplier` ระยะเวลาของการรอก่อนการ retry แต่ละครั้งของ client จะเริ่มต้นที่ 200 ms และเพิ่มขึ้นเป็นสองเท่าในทุกรอบ ดังนั้นการรอจะเป็น 200, 400, 800 และ 1,600 ms ตามลำดับ ซึ่งรวมแล้วประมาณ 3 วินาทีก่อนที่ client จะยอมแพ้ หากไม่มีการเปลี่ยนแปลงค่า default

เกี่ยวกับ `max_backoff_ms` มันคือเพดานสูงสุดของการรอในแต่ละรอบ ซึ่งการมีผลของค่านี้จะเกิดขึ้นก็ต่อเมื่อคุณได้เพิ่ม `max_attempts` ให้สูงกว่า 7

เกี่ยวกับ `jitter_ratio` ค่า 0.25 หมายความว่าโดยทั่วไปแล้วเวลารอของแต่ละรอบจะถูกสุ่มให้คลาดเคลื่อนได้ ±25% เพื่อที่ client หลายตัวจะไม่ retry พร้อมกันในเวลาเดียวกัน แต่ค่า 0.25 นี้ทีมของเรายังไม่ได้วัดผลกับ traffic จริงของ production โดยค่านี้มาจากผลของการทดสอบโหลดบน staging เท่านั้น

## Request แบบ POST

สำหรับ request ที่ใช้ method POST มันจะไม่ถูก retry โดยอัตโนมัติ เพราะมันอาจทำให้เกิดการสร้างข้อมูลซ้ำบน server ปลายทางของคุณ client จะ retry POST ได้ก็ต่อเมื่อคุณได้ใส่ header `Idempotency-Key` มากับ request ของคุณ ถ้าคุณต้องการให้ POST ของคุณได้รับการ retry

สำหรับการ debug มันจะเป็นประโยชน์ที่จะเปิด log level `debug` ของ relaykit ซึ่งในทุกครั้งที่มีการ retry ของ request มันจะพิมพ์บรรทัดแบบนี้ออกมาใน log ของ service ของคุณ โดยค่า `wait_ms` จะไม่ตรงกับตารางข้างบนพอดีเพราะ jitter

```
relaykit retry attempt=2 wait_ms=412 status=503 host=ledger-api.internal
```

มันเป็นไปได้ที่จะปิดการ retry ทั้งหมดโดยการตั้งค่า `max_attempts: 1` ในกรณีที่ service ของคุณมีกลไก retry ของมันเองอยู่แล้ว
EOF
