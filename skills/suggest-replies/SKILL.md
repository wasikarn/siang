---
name: suggest-replies
description: Use when the user wants 3 replies to a message (brief, thorough, diplomatic) to pick from and send.
disable-model-invocation: true
---

# Suggest replies

Draft 3 replies to the given message, each ready to send as is. The leading word is **register**: every reply matches the message's register (formal, casual, urgent or sensitive) and its language.

Which skill fits and what to pair it with: `references/playbook.md`. The calls, checks and fallbacks: `references/runbook.md`. Open the section you need.

## 1. Read the message

Pin these down:

- **Core point:** the main idea or argument.
- **Ask:** what the sender wants the reader to believe, answer or do.
- **Why:** why the sender is writing now.
- **Scope:** what the message covers, and what it leaves open.
- **Register:** formal, casual, urgent or sensitive.
- **Expected reply:** an answer, a decision, an acknowledgement, a date, a document.

**Nothing given** (the request came with no text, file or URL; when it came with one, skip this paragraph and add no line about what you used): use content already in this conversation that fits (the last message, a pasted thread, a file or URL named earlier) and say in one line what you used. Else, when a page open in Orca's browser in the current workspace fits, read it through the `orca-cli` skill (`orca tab list` without `--worktree all`) and say in one line which page you used; when there is no Orca, no open page there, or the page does not fit, skip this step without mentioning Orca, the browser or the skipped steps. Else the whole reply is one line that asks for the message, pasted or as a link, and nothing else.

**Document (pdf, docx, pptx, xlsx):** convert it with `markitdown <file>` first; in a converted spreadsheet `NaN` marks an empty cell: read it as blank, not as a value.

Done when you can state the ask and the expected reply in one sentence each.

## 2. Draft the replies

- **Option 1, brief:** answers the ask directly in 2-3 sentences. For when the user is busy or the answer is simple.
- **Option 2, thorough:** answers every point the message raises, with the context and detail each needs. For when completeness matters.
- **Option 3, diplomatic:** measured, careful phrasing that acknowledges complexity, feelings or the relationship. For a sensitive or high-stakes message.

All 3 are written as the user, in the message's language and register. In a bot home that holds `voice-profile.md`, write in that voice. Where the reply needs a fact only the user knows (a date, a yes or no, a number), leave a clear placeholder such as `[date]` instead of guessing.

When the message is ambiguous, let the 3 options span its likely readings, from brief to detailed, and say so in the note.

Done when each option answers the ask, the 3 differ in length and care as described, and every unknown fact is a placeholder.

## 3. Check

Score the set 1-10 privately against steps 1-2. Below 10: revise once more, or name the shortfall in the reply (the message is unclear, the source could not be read, the context is missing). The score stays private.

## 4. Reply

Reply in this shape:

```
**In short:** <what the message asks, in one sentence>

**Option 1 — Brief:** <reply>

**Option 2 — Thorough:** <reply>

**Option 3 — Diplomatic:** <reply>
```

- **Note:** after the options, one line for any ambiguity, placeholder or shortfall from steps 2-3.
- **Label language:** write every fixed line, heading and label of the shape above, and the follow-up question, in the language the user asks for, else the one they write the request in, else (a bare command) the source's. The 3 replies stay in the message's language. In Thai: "สรุปสั้นๆ", "แบบที่ 1: สั้น", "แบบที่ 2: ละเอียด", "แบบที่ 3: นุ่มนวล".
- **Sentence case:** titles and labels capitalise only the first word and proper nouns.
- **Plain words:** simple sentences and common words.
- **Follow-up question:** end with one question (two sentences at most) that offers the next step, such as tailoring one option or sending it, worded so a reply like "yes please" starts it.
