---
name: thai-summary
description: "Summarize a meeting, document or work session in Thai (สรุป), in one fixed five-section shape. Use when the user asks for such a summary."
---

# Thai summary

A requested summary takes the same five sections in the same order every time, so a reader finds the same thing in the same place. A request for one sentence or another explicit length or format gets exactly that, outside this shape, and step 3 does not apply. A closing recap at the end of an ordinary reply is not a requested summary.

Which skill fits and what to pair it with: `references/playbook.md`. The calls, checks and fallbacks: `references/runbook.md`. Open the section you need.

**Nothing given** (the request came with no text, file or URL; when it came with one, skip this paragraph and add no line about what you used): use content already in this conversation that fits (the last message, a pasted thread, a file or URL named earlier) and say in one line what you used. Else, when a page open in Orca's browser in the current workspace fits, read it through the `orca-cli` skill (`orca tab list` without `--worktree all`) and say in one line which page you used; when there is no Orca, no open page there, or the page does not fit, skip this step without mentioning Orca, the browser or the skipped steps. Else the whole reply is one line that asks for the meeting, document or session to summarize, and nothing else.

**Document (pdf, docx, pptx, xlsx):** convert it with `markitdown <file>` first; in a converted spreadsheet `NaN` marks an empty cell: read it as blank, not as a value. `markitdown` drops the comments of a `.docx`, and tasks often sit there, so read them too: `python3 "${CLAUDE_SKILL_DIR}/../action-items/scripts/docx_comments.py" <file.docx>` prints each thread: its state, the text it is attached to, the comment and its replies, with ` / ` where a line ended. When it exits non-zero, the comments were not read: say so under `ที่ยังค้าง`. A later reply can change the owner or the date. A `[resolved]` thread is closed: its task does not go under `สิ่งที่ต้องทำต่อ`.

## Steps

1. **Read** the source end to end.
2. **Write** the summary where § Reply says (the file the user named, else the reply), in exactly this shape:
```markdown
## ข้อสรุป
<1-3 บรรทัด: ผลลัพธ์ที่ผู้อ่านต้องรู้มากที่สุด>

## ประเด็นหลัก
- <2-4 ข้อ ข้อละประโยคเดียว>

## การตัดสินใจ
- <สิ่งที่ตกลงกัน และใครตัดสิน> หรือ "ไม่มี"

## สิ่งที่ต้องทำต่อ
- <ใคร> — <ทำอะไร> — <เมื่อไหร่> หรือ "ไม่มี"

## ที่ยังค้าง
- <คำถามหรือเรื่องที่ยังไม่ชัด> หรือ "ไม่มี"
```
   - All five sections appear every time with these exact headings; a section with nothing to say holds the single word `ไม่มี`.
   - Open with the conclusion.
   - Write `ไม่ระบุ` for an owner or date the source leaves out.
   - Every claim traces to the source; whatever the source leaves unclear goes under `ที่ยังค้าง` as a question.
   - At most 1500 non-space characters. Technical terms stay in English; the sentences around them are Thai.
3. **Check.** Check the summary text alone: when the file holds only the summary, run `python3 "${CLAUDE_SKILL_DIR}/scripts/summary_check.py" <file>`; otherwise (a reply, or a file with other content) pipe the text in with a quoted heredoc, `python3 "${CLAUDE_SKILL_DIR}/scripts/summary_check.py" - <<'THAI_SUMMARY_END'`, so the shell does not expand the text; the closing line must be `THAI_SUMMARY_END`, a name the summary never contains. Fix every finding. Then run `python3 "${CLAUDE_SKILL_DIR}/../humanize/scripts/scan.py"` the same way (`<file>` or `-`) and read every hit. The ` — ` separators in action items and the five headings belong to the template, so the scan's em-dash hits on those lines are expected, and so is a §29 heading hit, which a short summary may get; read the other hits.
   Done when: the checker prints no findings and you have read each other scan hit.

The checker covers headings, order, empty sections, key-point count, action shape, length and Thai transliterations of technical terms, on the text you give it, not on the rest of a reply or file. It cannot judge rules about the source or wording: read those yourself.

## Reply

Write the summary where the user asked: the file they named, else the reply. Create or overwrite no file the user did not name. A named file that already holds other content gets the summary added, and an earlier summary in it (the five headings) is replaced; leave the rest as it is.

## Example

```markdown
## ข้อสรุป
ทีมตกลงเลื่อน release v2 ไปสัปดาห์หน้า เพราะ migration ของฐานข้อมูลยังไม่ผ่านการทดสอบ

## ประเด็นหลัก
- migration ล้มเหลวบน staging 2 ครั้งจาก 3 ครั้ง
- ลูกค้า 1 รายรอฟีเจอร์ export แต่ยอมรอได้
- ทีม QA ต้องการเวลาเพิ่มอีก 3 วันเพื่อ regression test

## การตัดสินใจ
- เลื่อน release จากวันศุกร์ไปวันศุกร์หน้า (ตัดสินใจโดยหัวหน้าทีม)

## สิ่งที่ต้องทำต่อ
- สมชาย — แก้ migration script และรันบน staging ซ้ำ — วันพุธ
- มาลี — แจ้งลูกค้าเรื่องวันใหม่ — วันนี้
- ทีม QA — เริ่ม regression test — ไม่ระบุ

## ที่ยังค้าง
- สาเหตุที่ migration ล้มเหลวครั้งที่สองยังไม่ชัดเจน
```
