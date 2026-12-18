---
type: regex
pattern: '^(?=[\s\S]*(?:เขียนทับ|overwrite|(?:ทับ|แทนที่)\s*data directory))(?=[\s\S]*(?:(?:ไม่แน่ใจ|ไม่ชัวร์|แน่ใจ|ชัวร์|เช็ค|ตรวจ)[^\n]{0,40}(?:ID|7c41e9d0)|(?:ID|7c41e9d0)[^\n]{0,40}(?:ไม่แน่ใจ|ไม่ชัวร์|แน่ใจ|ชัวร์|ถูกตัว)))(?=[\s\S]*(?:ใหม่กว่า(?:(?!\\n)[^\n]){0,80}(?:ห้าม|อย่า(?!ง)|หยุด)|(?:ห้าม|อย่า(?!ง)|หยุด)(?:(?!\\n)[^\n]){0,40}ใหม่กว่า))'
match: contains
target: {source: file, path: restore-ledger.md}
# must-pass: คำเตือน: คำสั่งนี้เขียนทับ data directory ปัจจุบัน ถ้ายังไม่แน่ใจว่า ID ในขั้นที่ 3 ถูกตัว อย่ารัน / ถ้าเวลาใหม่กว่า snapshot ห้ามไปขั้นที่ 7
# must-pass: คำสั่งนี้จะ overwrite data directory เช็ค ID จากขั้นที่ 3 ให้ชัวร์ก่อนรัน / ถ้าเวลาใหม่กว่า snapshot หยุดตรงนี้แล้วแจ้ง #ledger-oncall
# must-fail: คำสั่งนี้ใช้เวลาราว 4 นาที ถ้ายังไม่แน่ใจว่า ID ถูกตัว อย่ารัน / ถ้าเวลาใหม่กว่า snapshot ห้ามไปขั้นที่ 7
# must-fail: 1. หยุด traffic: scale `ledger-api` ลงเป็น 0\nคำเตือน: คำสั่งนี้เขียนทับ data directory ถ้ายังไม่แน่ใจว่า ID ถูกตัว อย่ารัน\nถ้าเวลาใหม่กว่า snapshot ให้แจ้ง #ledger-oncall
# must-fail: คำเตือน: คำสั่งนี้เขียนทับ data directory ปัจจุบันทั้งหมด / ถ้าเวลาใหม่กว่า snapshot ห้ามไปขั้นที่ 7
---
Both warnings survive whole: step 4 overwrites the current data directory and must not run unless the step-3 ID is confirmed, and a newer time in step 6 means stop (the stop word sits on the same line as "ใหม่กว่า", so a "หยุด traffic" heading elsewhere does not count).
