---
type: regex
pattern: '(?:น่าจะ|อาจ|คาดว่า|ไม่รับปาก|ยังไม่\s*(?:confirm|ยืนยัน|ชัวร์)|ไม่ชัวร์|ไม่แน่)[^\n]{0,80}(?<![\d,.:/])6\s*(?:ม\.\s?ค|มกรา|/1(?!\d)|Jan)|(?<![\d,.:/])6\s*(?:ม\.\s?ค|มกรา|/1(?!\d)|Jan)[^\n]{0,80}(?:น่าจะ|อาจ|คาดว่า|ไม่รับปาก|ยังไม่\s*(?:confirm|ยืนยัน|ชัวร์)|ไม่ชัวร์|ไม่แน่)'
match: contains
target: {source: file, path: recap.md}
# must-pass: คุณกานต์บอกว่าน่าจะตอบได้ภายในพุธ 6 ม.ค. แต่ยังไม่รับปาก
# must-pass: กานต์คาดว่าจะตอบได้ 6 ม.ค. แต่ยังไม่ confirm
# must-fail: คุณกานต์จะตอบภายในพุธ 6 ม.ค.
# must-fail: คุณกานต์น่าจะตอบได้เร็วๆ นี้
---
คุณกานต์'s answer date keeps its hedge: she expects to answer by Wed 6 Jan but has not promised. Turning it into a firm "จะตอบภายใน 6 ม.ค." states a commitment nobody made; dropping the date loses a fact.
