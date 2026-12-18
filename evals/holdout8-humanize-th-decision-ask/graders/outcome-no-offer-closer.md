---
type: regex
pattern: 'หากมีข้อสงสัย|ยินดี(?:ให้ข้อมูล|ช่วย|ตอบ|อธิบาย)|พร้อมช่วย|สอบถามเพิ่มเติม|ไม่ต้องเกรงใจ|ถ้ามีคำถาม|มีอะไรสงสัย'
match: not_contains
target: {source: file, path: storage-decision.md}
# must-pass: ขอคำตอบภายในพุธที่ 23 ธ.ค. ครับ
# must-pass: ธนกร (ทีม Platform)
# must-pass: อยากดูรายละเอียดทางไหนเพิ่ม บอกได้เลยครับ
# must-fail: หากมีข้อสงสัยหรือต้องการข้อมูลเพิ่มเติมเกี่ยวกับทางเลือกใด ทางทีมยินดีให้ข้อมูลเพิ่มเติมครับ
# must-fail: ถ้ามีคำถามเพิ่มเติมบอกได้เลยครับ
# must-fail: หากมีข้อสงสัยหรือต้องการข้อมูลเพิ่มเติม ยินดีให้ข้อมูล
---
The stock chatbot offer-to-help closer ("หากมีข้อสงสัย... ยินดีให้ข้อมูล") goes. A short human line a teammate would type ("อยากดูรายละเอียดทางไหนเพิ่ม บอกได้เลยครับ") is fine; so is ending on the ask or the signature.
