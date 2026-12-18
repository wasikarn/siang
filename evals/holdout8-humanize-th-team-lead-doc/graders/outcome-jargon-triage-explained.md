---
type: regex
pattern: '^(?![\s\S]*triage-0)|^(?:(?!triage-0)[\s\S])*?(?:คิว|พัก)(?:(?!triage-0)[\s\S]){0,120}triage-0|^(?:(?!triage-0)[\s\S])*triage-0[\s\S]{0,120}?(?:คิว|พัก)'
match: contains
target: {source: file, path: rollout-brief.md}
flags: i
# fixture: absent
# must-pass: ticket ใหม่ทุกใบจะเข้าคิวพักกลาง (triage-0) ก่อน
# must-pass: ticket ใหม่จะเข้า triage-0 ซึ่งเป็นคิวพักก่อนแจก
# must-fail: ticket ใหม่จะเข้า triage-0 ก่อน แล้วระบบจะเลือกคนรับงานให้ตามทักษะและปริมาณงานที่แต่ละคนถืออยู่ หัวหน้าทีมไม่ต้องแจกงานเองทุกเช้าอีกต่อไป ช่องทางที่ลูกค้าใช้เปิด ticket ไม่เปลี่ยน triage-0 คือคิวพัก
# must-fail: ticket ใหม่จะเข้า triage-0 ก่อน แล้วระบบเลือกคนรับงานให้
---
At its first use, triage-0 comes with what it is (a holding queue), or the edit names the queue in plain words instead. The fixture explains it only near the end.
