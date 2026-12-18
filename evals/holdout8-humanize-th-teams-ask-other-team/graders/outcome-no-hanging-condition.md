---
type: regex
pattern: '(?:ไหม|มั้ย|หรือไม่|หรือเปล่า)\s*(?:นะ)?\s*(?:ครับ|คะ)?\s*(?:ถ้า|หาก|ในกรณี)'
match: not_contains
target: {source: file, path: infra-request.md}
flags: m
# must-pass: ถ้ายังมี resource เหลือ ขอ VM 4 vCPU / 16 GB RAM / disk 200 GB ได้ไหมครับ
# must-pass: ถ้าไม่ขัดกับ policy ของทีม ใช้ Tuktuk กับเครื่องของ Infra ได้ไหม
# must-pass: disk 200 GB เป็น SSD ถ้าเป็นไปได้ครับ
# must-fail: ทีม Infra จัดให้ได้หรือไม่ ในกรณีที่ยังมี resource เหลือครับ
# must-fail: ใช้กับเครื่องของ Infra ได้ไหมครับ หากไม่ขัดกับ policy ของทีม
# must-fail: จัดให้ได้ไหม ถ้ายังมี resource เหลือครับ
---
A condition hung after the question, in English word order ("...ได้หรือไม่ ในกรณีที่...", "...ได้ไหมครับ หากไม่ขัดกับ..."), moves in front of the question or goes. A trailing condition that is not hung on a question, such as "เป็น SSD ถ้าเป็นไปได้", is normal Thai and passes.
