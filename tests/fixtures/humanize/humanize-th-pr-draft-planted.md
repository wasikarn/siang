## สรุป

แก้ `hooks/session/skill-usage-telemetry.sh` ให้ log skill ที่พิมพ์เองซึ่ง resolver มองไม่เห็นได้ครบ ทั้ง built-in (`bundled`) และ plugin

นี่คือส่วนที่ 2 ของ #1035 ที่ re-apply บน `develop` ปัจจุบัน

## ปัญหา

- ตอนผู้ใช้พิมพ์ชื่อ skill เอง ถ้า resolver ไม่รู้จักชื่อนั้น hook จะทิ้ง row ทิ้ง
- skill ที่มากับระบบ (built-in) และ skill จาก plugin ไม่อยู่ใน resolver จึงหายจาก telemetry log ทั้งหมด

## สิ่งที่แก้

- hook อ่านค่า `command_source` เพิ่ม
- ถ้า resolver ไม่รู้จักชื่อ แต่ `command_source` เป็น `bundled` หรือ `plugin` จะเก็บ row ไว้ใน log
- กรณีอื่นที่ resolver ไม่รู้จักยังถูกทิ้งเหมือนเดิม

## ส่วนที่ไม่ได้ทำ

ส่วนที่ 1 ของ #1035 (ไม่ใส่ hook body ใน repo ที่ไม่มี `git-hooks/`) ไม่ได้ re-apply เพราะ `git-hooks/` ถูกลบออกจาก repo แล้ว ส่วนนั้นจึงไม่มีผลอีกต่อไป

## Test

- เพิ่ม test case ใหม่ 3 ข้อใน `tests/hooks/test-skill-usage-telemetry.sh`
- `test-skill-usage-telemetry.sh`: 35/35 ก่อนแก้ เป็น 38/38 หลังแก้
- ทุก file ใน `tests/hooks` (14 file) exit 0
