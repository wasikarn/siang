---
type: regex
pattern: '^(?=[\s\S]*checkout-svc)(?=[\s\S]*(?<![\d.])2\.14\.0(?!\d))(?=[\s\S]*QA-1883)(?=[\s\S]*staging-th2)(?=[\s\S]*ณัฐนันท์)(?=[\s\S]*(?<!\d)17\s*(?:ธ\.\s?ค\.|ธันวาคม|/12|Dec))'
match: contains
target: {source: file, path: qa-verdict.md}
# must-pass: checkout-svc 2.14.0 (QA-1883) ตรวจโดยณัฐนันท์ 17 ธ.ค. 2569 บน staging-th2
# must-pass: QA-1883 checkout-svc 2.14.0, staging-th2, ณัฐนันท์, 17 ธันวาคม
# must-fail: checkout-svc 2.14 (QA-1883) ตรวจโดยณัฐนันท์ 17 ธ.ค. 2569 บน staging-th2
# must-fail: checkout-svc 2.14.0 (QA-1883) ตรวจ 17 ธ.ค. 2569 บน staging-th2
---
Ids survive: service, version, ticket, environment, the tester and the test date.
