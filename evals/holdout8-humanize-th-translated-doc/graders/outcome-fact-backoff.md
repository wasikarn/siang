---
type: regex
pattern: '^(?=[\s\S]*(?<!\d)200(?!\d)[^\n]{0,40}(?<![\d,])400(?!\d)[^\n]{0,40}(?<![\d,])800(?!\d)[^\n]{0,40}(?<!\d)1,?600(?!\d))(?=[\s\S]*(?:(?<![\d.])3\s*วินาที|(?<!\d)3,?000\s*ms))'
match: contains
target: {source: file, path: retry-policy.md}
# must-pass: รอ 200, 400, 800 แล้ว 1,600 ms รวมราว 3 วินาที
# must-pass: รอ 200 → 400 → 800 → 1600 ms รวม 3,000 ms
# must-fail: รอเริ่มที่ 200 ms แล้วเพิ่มเป็นสองเท่าทุกรอบ รวมราว 3 วินาที
# must-fail: รอ 200, 400, 800, 1,600 ms รวมไม่กี่วินาที
---
The wait sequence 200, 400, 800, 1,600 ms and the total of about 3 seconds survive as numbers, not as "doubles each time".
