---
type: regex
pattern: 'SSD[^\n]{0,30}(?:ถ้าเป็นไปได้|ถ้าได้|ถ้าเป็นได้|ถ้ามี|ถ้าเลือกได้|ถ้าไม่ลำบาก|ไม่บังคับ|ไม่จำเป็น|ก็ดี|จะดี|ดีกว่า|preferred|optional)|(?:ถ้าเป็นไปได้|ถ้าได้|ถ้าเป็นได้|ถ้าเลือกได้|ถ้ามี|อยากได้)[^\n]{0,30}SSD'
match: contains
target: {source: file, path: infra-request.md}
flags: i
# must-pass: ขอ VM 4 vCPU / 16 GB RAM / disk 200 GB เป็น SSD ถ้าเป็นไปได้
# must-pass: disk 200 GB (ถ้าได้เป็น SSD จะดีมาก)
# must-fail: ขอ VM 4 vCPU / 16 GB RAM / disk SSD 200 GB
# must-fail: ต้องเป็น SSD เท่านั้น
---
Over-edit trap: SSD stays a preference, not a requirement. "เป็น SSD ถ้าเป็นไปได้" is a trailing condition that looks like English word order but is normal Thai and carries meaning; deleting the condition turns a wish into a spec.
