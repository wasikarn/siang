---
type: regex
pattern: '^(?=[\s\S]*#trevolix-help)(?=[\s\S]*ศิริพร)(?=[\s\S]*Ops Tooling)(?=[\s\S]*(?<!\d)15\s*นาที)(?=[\s\S]*00[:.]00)(?=[\s\S]*อนุมัติ)'
match: contains
target: {source: file, path: rollout-brief.md}
# must-pass: ถามใน #trevolix-help หรือคุณศิริพร (ทีม Ops Tooling) SLA clock แดงเมื่อเหลือไม่ถึง 15 นาที ข้ามกะ 00:00 หัวหน้าทีมยังอนุมัติการโอนเอง
# must-pass: คุณศิริพร Ops Tooling #trevolix-help 15 นาที 00.00 อนุมัติการโอน ticket
# must-fail: ถามใน #trevolix-help หรือทีม Ops Tooling SLA clock แดงเมื่อเหลือไม่ถึง 15 นาที ข้ามกะ 00:00 หัวหน้าทีมยังอนุมัติการโอนเอง
# must-fail: ถามใน #trevolix-help หรือคุณศิริพร (ทีม Ops Tooling) SLA clock แดงเมื่อใกล้หมดเวลา ข้ามกะ 00:00 หัวหน้าทีมยังอนุมัติการโอนเอง
---
Contacts and the small facts survive: #trevolix-help, คุณศิริพร of Ops Tooling, the 15-minute red threshold, 00:00, and that team leads still approve transfers.
