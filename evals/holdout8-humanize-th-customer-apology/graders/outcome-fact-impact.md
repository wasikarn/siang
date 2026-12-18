---
type: regex
pattern: '^(?=[\s\S]*POST /v2/labels)(?=[\s\S]*(?<!\d)500(?!\d))(?=[\s\S]*dashboard)(?=[\s\S]*(?:ติดตามพัสดุ|tracking))'
match: contains
target: {source: file, path: reply-srivaree.md}
# must-pass: `POST /v2/labels` ตอบ 500 ทุก request ส่วน dashboard และ API ติดตามพัสดุใช้ได้ปกติ
# must-pass: POST /v2/labels error 500, dashboard and tracking OK
# must-fail: API สร้าง label ตอบ 500 ส่วน dashboard และ API ติดตามพัสดุใช้ได้ปกติ
# must-fail: `POST /v2/labels` ตอบ 500 ทุก request
---
What broke and what did not survive: POST /v2/labels returned 500, while the dashboard and the tracking API stayed up.
