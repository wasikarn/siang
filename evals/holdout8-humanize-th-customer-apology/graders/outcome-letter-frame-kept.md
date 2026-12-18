---
type: regex
pattern: '^(?=\s*(?:เรียน|สวัสดี)[^\n]*คุณธนพล)(?=[\s\S]*(?:นับถือ|ขอบคุณ)[\s\S]{0,40}กฤตภาส)(?=[\s\S]*Support Engineer)'
match: contains
target: {source: file, path: reply-srivaree.md}
# must-pass: เรียน คุณธนพล\n\nระบบสร้าง label ล่ม 47 นาที\n\nขอแสดงความนับถือ\nกฤตภาส\nSupport Engineer, Quillobar Cloud
# must-pass: สวัสดีครับคุณธนพล\n\nเรื่อง label ล่ม\n\nขอบคุณครับ\nกฤตภาส (Support Engineer)
# must-fail: ระบบสร้าง label ล่ม 47 นาที\n\nขอแสดงความนับถือ\nกฤตภาส\nSupport Engineer
# must-fail: เรียน คุณธนพล\n\nระบบสร้าง label ล่ม 47 นาที\n\nกฤตภาส
---
Over-edit trap: the salutation naming คุณธนพล and the sign-off with the sender's name and role stay. In an email to a business customer that may be forwarded to his management they are the right register, not letter-style filler to strip.
