---
name: action-items
description: Use when pulling action items (task, owner, deadline, status) and decisions from notes, a thread or a transcript into one table.
disable-model-invocation: true
---

# Action items

Pull every task, owner and deadline out of the given content, plus the decisions it records. The leading word is **commitment**: every row traces to something in the text that someone committed to, was asked to do, or agreed on. A row with no commitment behind it does not go in.

Which skill fits and what to pair it with: `references/playbook.md`. The calls, checks and fallbacks: `references/runbook.md`. Open the section you need.

**Nothing given** (the request came with no text, file or URL; when it came with one, skip this paragraph and add no line about what you used): use content already in this conversation that fits (the last message, a pasted thread, a file or URL named earlier) and say in one line what you used. Else, when a page open in Orca's browser in the current workspace fits, read it through the `orca-cli` skill (`orca tab list` without `--worktree all`) and say in one line which page you used; when there is no Orca, no open page there, or the page does not fit, skip this step without mentioning Orca, the browser or the skipped steps. Else the whole reply is one line that asks for the notes, thread or transcript, and nothing else.

**Document (pdf, docx, pptx, xlsx):** convert it with `markitdown <file>` first; in a converted spreadsheet `NaN` marks an empty cell: read it as blank, not as a value. `markitdown` drops the comments of a `.docx`, and tasks often sit there, so read them too: `python3 "${CLAUDE_SKILL_DIR}/scripts/docx_comments.py" <file.docx>` prints each thread: its state, the text it is attached to, the comment and its replies, with ` / ` where a line ended. When it exits non-zero, the comments were not read: say so in the note. A later reply can change the owner or the date. A `[resolved]` thread is closed: it is not an open task, so leave it out of the table and name it in the note.

## 1. Find the commitments

Read the whole content and mark each commitment:

- **Action verbs:** create, send, review, schedule, follow up, fix, ship.
- **Promises:** "I will", "we agreed", "action item".
- **Requests and assignments:** "please", "can you", "you'll need to".

Done when every sentence with an action, promise or request is marked, and each marked task is one specific, doable thing.

## 2. Find the owner

For each task:

- **Named:** the person the text ties to it.
- **Role:** a team or role ("engineering will...", "the team should..."), written as the role.
- **Unclear:** "Not specified". Leave the guess out.

## 3. Find the deadline

For each task:

- **Explicit:** the date or time as given.
- **Relative:** convert "by Friday" or "next week" to a date, counted from the content's own date (a meeting date, a message timestamp). With no date in the content, count from today (`date`) and say which anchor you used in the note.
- **Urgency:** carry "ASAP", "before the meeting" or "blocker" into the deadline cell when no date exists.
- **None:** "Not specified".

## 4. Set status and find decisions

- **Status per task:** Open by default; Blocked when the text names a blocker; Waiting when it waits on someone else or needs a follow-up confirmation.
- **Decided:** conclusions reached ("we decided", "agreed", "approved").
- **Rejected or deferred:** what was turned down or pushed later, with the reason when the text gives one.

Done when every task has an owner, a deadline and a status (each possibly "Not specified"), and every decision, rejection and deferral is listed.

## 5. Check

Score the result 1-10 privately against steps 1-4. Below 10: read the content once more for missed commitments, or name the shortfall in the note (the content holds no tasks, the source could not be read, a transcript is partial). The score stays private.

## 6. Reply

When there are action items:

```
| Action item | Owner | Deadline | Status |
| ----- | ----- | ----- | ----- |
| <specific task> | <name, role or "Not specified"> | <date, urgency or "Not specified"> | <Open, Blocked or Waiting> |
```

When the content records decisions:

```
**Decisions made**

- **Decided:** <decision>
- **Rejected:** <what, and why when given>
- **Deferred:** <what, and until when when given>
```

- **No action items:** say so in one line, then the decisions if any.
- **Note:** one line after the table for the date anchor from step 3 or any shortfall from step 5.
- **Long bullet lists:** start each bullet with a short bold label, then the explanation.
- **Label language:** write every fixed line, heading and label of the shape above, and the follow-up question, in the language the user asks for, else the one they write the request in, else (a bare command) the source's. The content keeps the source's language unless the user asks for another. In Thai: "งานที่ต้องทำ", "ผู้รับผิดชอบ", "กำหนดส่ง", "สถานะ"; "ไม่ระบุ"; "เปิดอยู่", "ติดปัญหา", "รออยู่"; "เรื่องที่ตัดสินใจแล้ว", "ตกลง", "ไม่เอา", "เลื่อนไปก่อน".
- **Sentence case:** headings, labels and table headers capitalise only the first word and proper nouns.
- **Plain words:** simple sentences and common words.
- **Follow-up question:** when the reader could act on the list, end with one question (two sentences at most) that offers the next step, such as drafting the follow-up message to the owners, worded so a reply like "yes please" starts it.
