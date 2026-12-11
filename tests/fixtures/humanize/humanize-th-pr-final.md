แก้ `hooks/session/skill-usage-telemetry.sh` ให้ log skill built-in และ plugin ที่พิมพ์ชื่อเอง แม้ resolver จะไม่รู้จักชื่อนั้น

เดิม hook ทิ้ง row ของชื่อที่ resolver ไม่รู้จัก และ skill built-in กับ plugin ไม่อยู่ใน resolver เลยหายจาก telemetry log ตอนนี้ hook อ่าน `command_source` เพิ่ม ถ้าเป็น `bundled` หรือ `plugin` ก็เก็บ row ไว้

PR นี้คือส่วนที่ 2 ของ #1035 ที่ re-apply บน `develop` ปัจจุบัน ส่วนที่ 1 (ไม่ใส่ hook body ใน repo ที่ไม่มี `git-hooks/`) ไม่ได้เอามา เพราะ repo ลบ `git-hooks/` ไปแล้ว

Test:
- เพิ่ม 3 case ใน `tests/hooks/test-skill-usage-telemetry.sh` ผ่าน 35/35 ก่อนแก้ และ 38/38 หลังแก้
- ทั้ง 14 file ใน `tests/hooks/` exit 0
