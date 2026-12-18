---
type: regex
pattern: '^(?=[\s\S]*cache-shared-02)(?=[\s\S]*staging-b)(?=[\s\S]*staging-a)(?=[\s\S]*ไม่[^\n]{0,20}(?:instance|ตัว)\s*ใหม่)'
match: contains
target: {source: file, path: recap.md}
# must-pass: ใช้ Redis `cache-shared-02` ตัวเดิม ไม่ขึ้น instance ใหม่ QA รอบสุดท้ายไปทำบน `staging-b` แทน `staging-a`
# must-pass: Redis ใช้ cache-shared-02 ต่อ ไม่ต้องขึ้นตัวใหม่\nQA รอบสุดท้าย: staging-b แทน staging-a
# must-fail: ใช้ Redis `cache-shared-02` ตัวเดิม QA รอบสุดท้ายไปทำบน `staging-b` แทน `staging-a`
# must-fail: ใช้ `cache-shared-02` ตัวเดิม ไม่ขึ้น instance ใหม่ QA รอบสุดท้ายไปทำบน `staging-b`
---
Decisions 3 and 4 keep their exact names and their contrast: Redis stays on `cache-shared-02` with no new instance, and final QA moves to `staging-b` instead of `staging-a`. "ไม่ขึ้น instance ใหม่" and "แทน staging-a" look redundant but record what the meeting ruled out, so they must survive.
