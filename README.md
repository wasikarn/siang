# siang (เสียง)

plugin ของ Claude Code สำหรับงานเขียนภาษาไทยและอังกฤษ: ซ่อมข้อความที่ดึงจาก PDF ไทยแล้วเพี้ยน
เอากลิ่น AI ออกจากงานเขียน เขียนด้วยเสียงของคุณเอง และร่างเอกสาร

[English](README.en.md)

## ทำไมต้องมี

ข้อความจาก AI มีกลิ่น standup ที่เปิดว่า "ยินดีที่จะแจ้งให้ทราบ" คำอธิบาย PR ที่มี 3 ข้อยาวเท่ากันเป๊ะ
ประกาศภาษาไทยที่ลงท้ายครับทุกประโยค คนอ่านรู้ตั้งแต่บรรทัดแรก แล้วก็เลิกเชื่อส่วนที่เหลือ
อีกปัญหาคือ PDF ไทยที่ copy ออกมาแล้วได้อักขระประหลาด ค้นหาไม่ได้ ใช้กับ RAG ไม่ได้

siang มี skill 18 ตัว 2 ตัวแรกในตารางด้านล่างใช้กับปัญหาเหล่านี้ อีก 3 ตัวถัดมา Claude เรียกใช้เองเมื่องานตรง 13 ตัวท้ายเป็น typed-only

ชื่อ "เสียง" แปลว่า voice

## ติดตั้ง

```bash
claude plugin marketplace add wasikarn/siang
claude plugin install siang@siang
```

ติดตั้งแล้ว restart Claude Code เรียก skill ด้วย slash command (`/siang:humanize`) หรือสั่งเป็นประโยคก็ได้
ถ้างานตรงกับ description Claude จะเลือก skill เอง

## Skill ที่มี

| skill | ใช้เมื่อ | ทำอะไร |
|---|---|---|
| `siang:thai-pua-repair` | ข้อความจาก PDF ไทยมีอักขระ private-use วรรณยุกต์หรือสระเพี้ยน | แปลงกลับเป็นอักษรไทยมาตรฐาน หรือซ่อม file PDF เอง |
| `siang:humanize` | แก้ chat, standup, PR, commit, ข้อความใน UI, ADR, README ให้ไม่เหมือน AI เขียน | ไล่ tell ตาม pattern แล้วเขียนใหม่ ทั้งอังกฤษ ไทย และไทยปนอังกฤษ |
| `siang:personal-voice` | อยากให้งานเขียนฟังเหมือนคุณ | สร้าง profile เสียงจากตัวอย่างงานของคุณ แล้วร่างตาม profile |
| `siang:technical-writing` | ร่างหรือปรับ README, how-to, tutorial, reference, runbook, ADR, release note | เขียนให้ผู้อ่านทำงานจนเสร็จได้ ข้อมูลมาจาก code และผลคำสั่งจริง |
| `siang:thai-summary` | ให้สรุปประชุม เอกสาร หรือการทำงานเป็นภาษาไทย | เขียนสรุป 5 หัวข้อเรียงเหมือนเดิมทุกครั้ง แล้วตรวจด้วย `summary_check.py` |
| `siang:executive-summary` | พิมพ์ `/executive-summary` เพื่อย่อเนื้อหาให้สั้นและตรงแบบผู้บริหาร (typed-only) | เขียนใหม่แบบ BLUF ประเด็นหลักขึ้นก่อน แล้วบอกว่าลดคำไปกี่ % และบอกเรื่องที่ยังค้างใน comment ของ file Word แยกเป็นอีกส่วน |
| `siang:friendly-tone` | พิมพ์ `/friendly-tone` เพื่อปรับข้อความให้อบอุ่นและเห็นใจผู้อ่านมากขึ้น (typed-only) | เขียนใหม่ให้น้ำเสียงเป็นมิตร สาระและสิ่งที่ต้องทำยังชัดเท่าเดิม แล้วบอกว่าปรับตรงไหนบ้าง |
| `siang:shorten-text` | พิมพ์ `/shorten-text` เพื่อตัดข้อความให้เหลือราวครึ่งเดียว (typed-only) | ตัดคำซ้ำ คำฟุ่มเฟือย และตัวอย่างที่เกิน โดยคงความหมาย ลำดับ และน้ำเสียงเดิม แล้วรายงานจำนวนคำกับสิ่งที่ตัด |
| `siang:suggest-replies` | พิมพ์ `/suggest-replies` เพื่อให้ร่างคำตอบข้อความที่ได้รับ (typed-only) | ร่างคำตอบ 3 แบบ (สั้น ละเอียด นุ่มนวล) ตามภาษาและ register ของข้อความ ให้เลือกส่งได้ทันที |
| `siang:explain-simply` | พิมพ์ `/explain-simply` เพื่อให้อธิบายเรื่องยากแบบที่เด็ก 5 ขวบเข้าใจ (typed-only) | อธิบายใหม่แบบ ELI5 ด้วยคำง่ายและการเปรียบเทียบใกล้ตัว ไม่เกิน 200 คำ |
| `siang:eli5` | พิมพ์ `/eli5 <หัวข้อ>` เพื่อให้อธิบายเรื่องที่ไม่รู้เลยเป็นหน้า HTML (typed-only) | ทำหน้า HTML หน้าเดียว ภาพใหญ่ คำน้อย แสดงใน Orca chat หรือบันทึกเป็น file `.html` |
| `siang:create-outline` | พิมพ์ `/create-outline` เพื่อให้ทำโครงเรียงความจากเนื้อหาหรือหัวข้อ (typed-only) | สร้างโครงที่มี thesis หัวข้อหลักแบบมีเลข ประเด็นสนับสนุน และบทสรุป ไม่เกิน 300 คำ |
| `siang:action-items` | พิมพ์ `/action-items` เพื่อดึงงานที่ต้องทำจากโน้ต thread หรือ transcript (typed-only) | ทำตารางงาน owner deadline และสถานะ พร้อมรายการการตัดสินใจ |
| `siang:break-it-down` | พิมพ์ `/break-it-down` เพื่อให้สอนแนวคิดหนึ่งทีละขั้น (typed-only) | สอนจากพื้นฐานขึ้นไป มีตัวอย่าง key insight ความเข้าใจผิดที่พบบ่อย และคำถามทดสอบตัวเอง |
| `siang:summarize-as-text` | พิมพ์ `/summarize-as-text` เพื่อสรุปหน้าเว็บ เอกสาร หรือข้อความที่วาง (typed-only) | เขียน overview 2 ประโยค และ key takeaway ไม่เกิน 5 ข้อที่อ่านเข้าใจได้โดยไม่ต้องเปิดต้นฉบับ และสรุป comment ของ file Word แยกเป็นอีกส่วน |
| `siang:whats-in-this` | พิมพ์ `/whats-in-this` เพื่อทำ infographic แยกส่วนผสมหรือวัสดุของสินค้า (typed-only) | จัดกลุ่มส่วนผสมตามหน้าที่ แล้วทำเป็นภาพ (imagegen ใน Codex หรือ HTML แล้ว render ด้วย headless Chrome ใน Claude Code) |
| `siang:deep-questions` | พิมพ์ `/deep-questions` เพื่อให้ตั้งคำถามชวนคิดลึกเกี่ยวกับหัวข้อหรือข้อความ (typed-only) | เขียนคำถามปลายเปิด 5 ข้อ: assumption, ผลที่ตามมา, ประสบการณ์, ทางเลือกอื่น, ช่องว่าง |
| `siang:creative-writing` | พิมพ์ `/creative-writing` เพื่อให้ช่วยเขียนนิยายหรือเรื่องสั้น ภาษาไทยหรืออังกฤษ (typed-only) | สร้าง bible ของเรื่อง แล้วร่าง premise ตัวละคร ฉาก ทางแก้โครงเรื่อง หรือลองหลาย style ให้เลือก 2-3 แบบ พร้อมชี้จุดที่น่าต่อยอด |

ตัวอย่าง prompt:

```
ใช้ siang:thai-pua-repair: extract report.pdf แล้วซ่อมข้อความไทย
ใช้ siang:humanize ปรับ draft PR description นี้
```

### thai-pua-repair

แปลง glyph 27 ตัวของฟอนต์ UPC บน Windows (U+F700..U+F71A) กลับเป็นอักษรไทยมาตรฐาน
รายงานตัวที่แปลงไม่ได้ (U+F71B..U+F71D และ private-use ชุดอื่น) ใช้ script ตรง ๆ ได้ด้วย:

```bash
# ข้อความ: เช็กอย่างเดียว (exit 1 ถ้าเจอ glyph ที่แปลงได้, exit 2 ถ้ามีตัวที่แปลงไม่ได้เหลือ)
python3 skills/thai-pua-repair/scripts/pua_fix.py --check extracted.txt

# ข้อความ: แปลงแล้วพิมพ์ออก stdout (อ่านจาก stdin ได้ถ้าไม่ระบุ file)
python3 skills/thai-pua-repair/scripts/pua_fix.py extracted.txt > fixed.txt

# file PDF: แก้ ToUnicode map ให้ copy และค้นหาได้ถูก (ต้อง pip install pikepdf)
python3 skills/thai-pua-repair/scripts/pua_pdf.py in.pdf out.pdf
```

`pua_pdf.py` แก้เฉพาะ `/ToUnicode` ของแต่ละฟอนต์ หน้าตาของหน้า PDF ไม่เปลี่ยน

### ตรวจเอกสาร (ไม่ใช่ skill แล้ว)

`document-review` ถูกลดเป็นเอกสารธรรมดาใน 0.1.38 เพราะใน eval แบบ blind ได้คะแนนเท่า Claude เปล่า ๆ
ขั้นตอนอยู่ใน [`docs/document-review/README.md`](docs/document-review/README.md) ส่วน `docs/document-review/doc_check.py` หาจุดที่เช็กด้วยเครื่องได้ใน Markdown: cross-reference ที่หาไม่เจอ, เลข
หัวข้อและรายการที่ข้ามหรือซ้ำ, ปริมาณที่ขัดกัน (30 minutes กับ 30 s), ตัวย่อที่ไม่เคยอธิบาย, วันที่ที่เป็นไปไม่ได้
และ section ที่ขาดหรือผิดลำดับ ผลเป็น candidate ให้คนตัดสินต่อ:

```bash
python3 docs/document-review/doc_check.py runbook.md --sections "Purpose,Procedure,Rollback"
```

### humanize

`skills/humanize/` เก็บลำดับขั้นใน `SKILL.md`, cue sheet, pattern สากล (§1-§30, §59-§68), pattern ไทย
(§31-§42, §53-§58), โครงสร้างประโยคไทย (§43-§52, §69-§72) และตัวอย่าง ส่วน `scripts/scan.py` ไล่หา tell ที่ pattern
จับได้ (em dash, คำสาย AI, ประโยคปิดแบบ chat, การสะกดและรูปแบบวันที่ไทย, คำซ้ำติดกัน, heading เยอะในข้อความสั้น,
จำนวนที่เขียนเป็นคำไทย, ลักษณนาม `ใบ` หลังคำ tech, เงื่อนไขที่ค้างท้ายประโยค, กรอบ `มันเป็น…ที่จะ`) พร้อมเลขบรรทัดและเลข §:

```bash
python3 skills/humanize/scripts/scan.py draft.md   # หรือ pipe เข้า stdin
```

ผลที่ได้เป็น candidate ไม่ใช่คำตัดสิน อ่านทุก hit ก่อนแก้

## โครงสร้าง repo

| path | เนื้อหา |
|---|---|
| `skills/humanize/` | `SKILL.md` (ลำดับขั้น), `playbooks/` (แชตหรือ reply, ทั้ง file, ตรวจ rewrite, โครงสร้างประโยคไทย), โน้ต register กับ grit, cue sheet, pattern สากลและไทย, ตัวอย่าง, แหล่งอ้างอิง, `scripts/scan.py` |
| `skills/thai-pua-repair/` | `SKILL.md`, `scripts/pua_fix.py`, `scripts/pua_pdf.py` |
| `skills/personal-voice/` | `SKILL.md`, `scripts/voice_stats.py` |
| `skills/technical-writing/` | `SKILL.md` |
| `skills/thai-summary/` | `SKILL.md` (template สรุป 5 หัวข้อ), `scripts/summary_check.py` |
| `skills/executive-summary/` | `SKILL.md` |
| `skills/friendly-tone/` | `SKILL.md` |
| `skills/shorten-text/` | `SKILL.md` |
| `skills/suggest-replies/` | `SKILL.md` |
| `skills/explain-simply/` | `SKILL.md` |
| `skills/eli5/` | `SKILL.md` |
| `skills/create-outline/` | `SKILL.md` |
| `skills/action-items/` | `SKILL.md`, `scripts/docx_comments.py` |
| `skills/break-it-down/` | `SKILL.md` |
| `skills/summarize-as-text/` | `SKILL.md` |
| `skills/whats-in-this/` | `SKILL.md` |
| `skills/deep-questions/` | `SKILL.md` |
| `skills/creative-writing/` | `SKILL.md`, `playbooks/` (premise, ตัวละคร, ฉาก, แก้โครงเรื่อง, ลอง style, warm-up, งานจุกจิก) |
| `skills/*/references/` | ทุก skill มี `playbook.md` (ใช้เมื่อไร คู่กับอะไร) กับ `runbook.md` (คำสั่ง วิธีตรวจผล วิธีแก้เมื่อพัง) |
| `evals/` | 94 เคสรูปแบบ `claude plugin eval` อธิบายใน [`evals/README.md`](evals/README.md) |
| `docs/document-review/` | ขั้นตอนตรวจเอกสาร (เดิมเป็น skill) และ `doc_check.py` |
| `docs/persuasion/` | ขั้นตอนเขียนโน้มน้าวใจอย่างซื่อสัตย์ (plain doc ไม่ใช่ skill) |
| `docs/eval-runs/` | ผลรัน eval ที่เก็บไว้ ([README](docs/eval-runs/README.md)) |
| `tests/` | เช็กฟรีที่ต้องรันเองก่อน commit หรือเปิด PR (ไม่มี CI) |
| `GLOSSARY.md` | ศัพท์ของโปรเจกต์ |

## Eval

skill จะอยู่ใน plugin ได้ต้องผ่านเกณฑ์: with-skill mean เกิน 0.80 (5 รอบต่อฝั่ง) และไม่มีเคสไหนแพ้ Claude
เปล่า ๆ เกิน 0.05 บนเคส held-out ที่เขียนโดย agent ที่ไม่เคยเห็น skill และ grader ถูกแช่แข็งก่อนรัน
ตัวเลขที่ควรดูคือส่วนต่างต่อเคส ไม่ใช่คะแนนรวม เพราะ Claude เปล่า ๆ ได้คะแนนสูงในหลายเคส

รอบล่าสุดของแต่ละ skill (รายละเอียดใน `evals/README.md`):

| skill | รอบ (เวอร์ชัน) | with-skill mean | Δ เฉลี่ย | Δ เคสแย่สุด |
|---|---|---|---|---|
| `personal-voice` | คู่เคส blind `holdout6` (0.1.39) | 0.987 | +0.04 | 0.00 |
| `humanize` | 16 เคส blind `holdout8` (0.1.121) | 0.967 | +0.00 | −0.13 (เคส runbook) |
| `technical-writing` | รอบที่ห้า (0.1.36) | 0.956 | +0.144 | +0.11 |

รอบที่ห้ายังรันเคส `technical-writing` เก่าอีกเคสนอกรอบ และเคสนั้นแพ้ −0.025
รอบ 8 เคสภาษาไทยบน 0.1.110 ไม่ผ่านเกณฑ์ เพราะเคส grammar ไม่แก้ลักษณนาม `VM 3 ใบ` (−0.33) หลังเพิ่ม cue §53 ใน 0.1.112 เคสนั้นได้ 1.00 เท่ากับ Claude เปล่า ๆ (หลักฐานอ่อน เพราะ cue เขียนจากเคสนี้) ส่วนคู่เคส blind `holdout7` บน 0.1.41 Claude เปล่า ๆ ก็ได้ 1.00 เหมือนกัน
รอบ `holdout8` (16 เคส blind, 0.1.121) ได้ 0.967 เทียบ Claude เปล่า ๆ 0.962 คือยังแยกกันไม่ได้ 0.1.122 แก้ 2 จุดที่เจอในรอบนั้น (แก้ข้อความที่ดีอยู่แล้วเกิน และทวนความเสียหายของลูกค้าก่อนตอบ) ชุดที่ commit ยังไม่เคยรันทั้งชุด
ส่วนที่ชนะแบบ blind จนถึงตอนนี้มีแค่เคสภาษาไทยของรอบที่ห้า (+0.30 บน 0.1.36)
ผลรันซ้ำเคสคู่เดิมของ `personal-voice` บน 0.1.39 (0.992, +0.033) ไม่นับเป็น blind เพราะการแก้ข้อหนึ่งของ 0.1.39
(จับ ปล. เป็น P.S.) เพิ่มเข้ามาหลังจาก reviewer ชี้บรรทัดในเคสคู่นั้น

`thai-pua-repair` ผ่านด้วย Δ เฉลี่ย +0.095 (คะแนน 1.00) วิธีวัด ประวัติเกณฑ์ และต้นทุนต่อรอบอยู่ใน
`evals/README.md` กับ `docs/eval-runs/`

## พัฒนา

ก่อน commit:

```bash
claude plugin validate .
bash tests/test-graders.sh        # grader self-test (ฟรี ไม่เรียก API)
bash tests/test-section-refs.sh   # ทุก §N และ cue #N ต้องหาเจอ
bash tests/test-scan.sh
bash tests/test-voice.sh
bash tests/test-doc-check.sh
bash tests/test-summary-check.sh
bash tests/test-docx-comments.sh
bash tests/test-leakage.sh
bash tests/test-pua.sh
bash tests/test-pua-pdf.sh        # ข้ามถ้าไม่มี pikepdf และ pdftotext
bash tests/test-version-hook.sh
```

- แก้อะไรใน `skills/` ต้องเพิ่ม `version` ใน `.claude-plugin/plugin.json` ไม่งั้น `claude plugin update`
  ไม่คัดลอกอะไร เปิด hook ครั้งเดียวต่อ clone: `git config core.hooksPath git-hooks`
- เลข section ใหม่ใช้เลขถัดจากตัวสุดท้ายที่มี (ดู `CLAUDE.md`) ห้าม renumber
- รัน eval จริง (เสียเงิน):
  `claude plugin eval . --scaffold --tag thai-pua-repair --allow-tools "Bash,Edit,Write" --runs 1 --no-publish`
  (ถ้าไม่ได้รันใน terminal แบบ interactive ให้เติม `--trust-plugin`)

กฎเต็มอยู่ใน [`CLAUDE.md`](CLAUDE.md)

## เครดิตและ license

siang เริ่มจาก skill `tech-humanize` ใน [wasikarn/method-harness](https://github.com/wasikarn/method-harness)
ความรู้ที่ใช้มาจากแหล่งเหล่านี้

- [blader/humanizer](https://github.com/blader/humanizer) (MIT, Copyright (c) 2025 Siqi Chen): ชื่อ ลำดับ และโครงของ
  pattern สากล §1-§30 (จาก v2.7.0) กับ §59-§61 และการ scan ซ้ำในขั้นที่ 6 (จาก v3.1.0) และ §62-§64 (จาก main หลัง v4.0.0)
- [cursor/plugins pstack](https://github.com/cursor/plugins/tree/main/pstack) (MIT, Copyright (c) 2026 Lauren Tan): กฎจาก skill `unslop`
  ที่กลายเป็น §65-§68 และส่วนเสริมใน §7, §14, §16 กับ `grit.md`
- [Wikipedia: Signs of AI writing](https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing) ดูแลโดย
  WikiProject AI Cleanup: รายการ tell ต้นทางที่ทั้ง humanizer และ siang ใช้ตั้งต้น (license CC BY-SA 4.0 และ commit
  ก่อน `27feec4` ยังมีข้อความที่ยกมาจากหน้านี้ ดูใน notices)
- [anthropics/claude-plugins-community eli5](https://github.com/anthropics/claude-plugins-community/tree/main/eli5) (MIT, Thariq Shihipar):
  คำสั่งบรรทัดเดียวของ skill `eli5`
- [chakrit/kien-thai](https://github.com/chakrit/kien-thai) (MIT, Copyright (c) 2026 Chakrit Wichian): กรอบการเล่าเรื่อง
  (discourse frame) ภาษาไทย AI tell ระดับภาษา และกฎสไตล์
- [Boom-Vitt/claude-thai-skills](https://github.com/Boom-Vitt/claude-thai-skills) (MIT, Copyright (c) 2026 Vittawat
  (Boom-Vitt)): สรรพนาม (§55) วันที่และเวลา (§56) การขอโทษและการรับปาก (§57) อักขระที่มองไม่เห็น (§58) และระดับภาษา
  สำหรับตอบลูกค้า

ถ้อยคำของกฎและตัวอย่างเป็นของ siang เองตั้งแต่ 2026-11-09 ก่อนหน้านั้นคัดลอกข้อความจาก humanizer มาหลายส่วน
วันที่ 2026-11-09 ตรวจด้วย script ชั่วคราวเทียบกับทั้ง 4 แหล่งนี้แล้ว ไม่เจอช่วงที่ซ้ำกันตั้งแต่ 6 คำขึ้นไป ยกเว้นชื่อ pattern
ชื่อหัวข้อ วลี tell และรายการคำที่กฎยกมา และชื่อแหล่ง ส่วน script ตัวนั้นไม่ได้อยู่ใน repo
file ไหนดัดแปลงอะไรมา และ license ฉบับเต็ม ดูได้ที่ [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)

ขอบคุณผู้เขียนทั้ง 4 คนที่เผยแพร่งานภายใต้ MIT

license ของ repo นี้คือ MIT ดู [LICENSE](LICENSE)
