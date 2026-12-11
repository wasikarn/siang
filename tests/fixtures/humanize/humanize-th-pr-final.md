แก้ `hooks/session/skill-usage-telemetry.sh` ให้ log skill built-in (`bundled`) และ skill จาก plugin ที่ผู้ใช้พิมพ์ชื่อเอง แม้ resolver จะไม่รู้จักชื่อนั้น

เดิมถ้า resolver ไม่รู้จักชื่อ hook จะทิ้ง row นั้นไป skill built-in กับ skill จาก plugin ไม่อยู่ใน resolver เลยไม่เคยขึ้นใน telemetry log ตอนนี้ hook อ่าน `command_source` เพิ่ม ถ้าเป็น `bundled` หรือ `plugin` ก็เก็บ row ไว้ ชื่ออื่นที่ resolver ไม่รู้จักยังทิ้งเหมือนเดิม

PR นี้คือส่วนที่ 2 ของ #1035 ที่ re-apply บน `develop` ปัจจุบัน ส่วนที่ 1 (ไม่ใส่ hook body ใน repo ที่ไม่มี `git-hooks/`) ไม่ได้เอามา เพราะ repo ลบ `git-hooks/` ไปแล้ว

Test:
- เพิ่ม 3 case ใน `tests/hooks/test-skill-usage-telemetry.sh` จาก 35/35 ก่อนแก้ เป็น 38/38 หลังแก้
- ทั้ง 14 file ใน `tests/hooks/` exit 0
