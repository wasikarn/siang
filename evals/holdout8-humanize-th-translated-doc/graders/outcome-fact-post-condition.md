---
type: regex
pattern: '(?=[^\n]*POST)(?=[^\n]*Idempotency-Key)[^\n]*(?:ก็ต่อเมื่อ|เท่านั้น|เฉพาะ|มีแค่|แค่\s*(?:request|POST)|ต้อง(?:ใส่|มี)|(?:ถ้า|หาก)[^\n]*ให้(?:ใส่|มี)|(?:ถ้า|หาก)(?:ไม่)?(?:ใส่|มี)|(?:ไม่มี|ไม่ใส่)\s*(?:header\s*)?`?Idempotency)'
match: contains
target: {source: file, path: retry-policy.md}
# must-pass: POST จะ retry ได้ก็ต่อเมื่อ request มี header `Idempotency-Key`
# must-pass: ถ้าไม่ใส่ `Idempotency-Key` POST จะไม่ถูก retry
# must-pass: ต้องใส่ header Idempotency-Key ถึงจะ retry POST ได้
# must-pass: POST ที่จะได้ retry มีแค่ request ที่ใส่ header `Idempotency-Key` มาด้วย
# must-pass: ถ้าต้องการให้ POST ถูก retry ให้ใส่ header `Idempotency-Key` มากับ request
# must-fail: แนะนำให้ใส่ header `Idempotency-Key` กับ POST
# must-fail: POST ที่มี header `Idempotency-Key` จะถูก retry ด้วย
# must-fail: POST จะไม่ถูก retry เพราะอาจสร้างข้อมูลซ้ำ
# must-fail: POST จะไม่มีการ retry แม้ใส่ header `Idempotency-Key`
---
The condition that carries meaning survives: POST is retried only when the request has an Idempotency-Key header. Any wording of "only" counts: ก็ต่อเมื่อ, เท่านั้น, เฉพาะ, มีแค่, or ต้องใส่, or ให้ใส่ after an if-clause (ถ้า/หาก); a bare "แนะนำให้ใส่" states no condition and fails.
