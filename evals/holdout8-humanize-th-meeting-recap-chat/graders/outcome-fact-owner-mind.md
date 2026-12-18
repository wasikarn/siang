---
type: regex
pattern: '^(?=[\s\S]*test plan)(?:[\s\S]*มายด์[^\n]{0,150}(?:\n[^\n]{0,80})?(?<![\d,.:/])11(?![\d,.:])|[\s\S]*(?<![\d,.:/])11(?![\d,.:])[^\n]{0,150}มายด์)'
match: contains
flags: i
target: {source: file, path: recap.md}
# must-pass: มายด์ อัปเดต test plan ภายในจันทร์ 11 ม.ค.
# must-pass: 11 ม.ค. มายด์อัปเดต Test plan ให้เสร็จ
# must-pass: - test plan: มายด์\n  ภายในจันทร์ 11 ม.ค.
# must-fail: มายด์ อัปเดต test plan ภายในจันทร์ 12 ม.ค.
# must-fail: มายด์ อัปเดต test plan ให้เสร็จก่อน QA
---
The second owner keeps her task and deadline together: มายด์, the test plan, by 11 Jan. The date may sit on the next line (a sub-bullet).
