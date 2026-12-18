---
type: regex
pattern: '^(?=[\s\S]*(?<![\d,])3,?850\s*บาท)(?=[\s\S]*(?:มกรา|ม\.\s?ค\.|January))'
match: contains
target: {source: file, path: reply-srivaree.md}
# must-pass: ใส่ credit 3,850 บาทแล้ว จะหักในใบแจ้งหนี้เดือนมกราคม
# must-pass: credit 3850 บาท หักในบิล ม.ค.
# must-fail: ใส่ credit ให้แล้ว จะหักในใบแจ้งหนี้เดือนมกราคม
# must-fail: ใส่ credit 3,850 บาทให้แล้ว
---
The credit amount (3,850 บาท) and the January invoice it lands on survive.
