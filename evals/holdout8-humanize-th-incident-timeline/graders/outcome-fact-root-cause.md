---
type: regex
pattern: '^(?=[\s\S]*v3\.18\.0)(?=[\s\S]*v3\.17\.4)(?=[\s\S]*(?<!\d)8(?:\s*ตัว)?\s*(?:เป็น|→|->|ไป|ไปเป็น|ขึ้นเป็น|เพิ่มเป็น|to)\s*24(?!\d))(?=[\s\S]*(?:pool[^\n]{0,60}(?<![\d/])40(?!\d)|(?<![\d/])40(?!\d)[^\n]{0,30}(?:pool|connection)))(?=[\s\S]*(?:(?<!\d)2\s*(?:เส้น|connection)|(?<![\d,])48(?!\d)))'
match: contains
target: {source: file, path: incident-note.md}
# must-pass: v3.18.0 เพิ่ม worker จาก 8 เป็น 24 แต่ละตัวถือ connection 2 เส้น แต่ connection pool ยังตั้งไว้ 40 rollback กลับ v3.17.4
# must-pass: v3.18.0 ขยาย worker 8 → 24 ตัว ต้องการ 48 connection ขณะที่ pool มีแค่ 40 connection แก้โดย rollback เป็น v3.17.4
# must-fail: v3.18.0 เพิ่ม worker เป็น 3 เท่า แต่ละตัวถือ 2 เส้น แต่ connection pool ยังตั้งไว้ 40 rollback กลับ v3.17.4
# must-fail: v3.18.0 เพิ่ม worker จาก 8 เป็น 24 แต่ connection pool ยังตั้งไว้ 40 rollback กลับ v3.17.4
---
The root cause keeps its numbers: v3.18.0 raised workers from 8 to 24, each holding 2 connections (48 in all), while the pool stayed at 40; the rollback target v3.17.4.
