---
name: friendly-tone
description: Use when rewriting text with more warmth and empathy while keeping its message intact, and listing what was softened.
disable-model-invocation: true
---

# Rewrite with a friendly tone

Rewrite the given text so it reads warmer and more empathetic. The leading word is **genuine**: the warmth a thoughtful colleague would actually write, with the professional substance and the message exactly as clear as before.

Which skill fits and what to pair it with: `references/playbook.md`. The calls, checks and fallbacks: `references/runbook.md`. Open the section you need.

**Nothing given** (the request came with no text, file or URL; when it came with one, skip this paragraph and add no line about what you used): use content already in this conversation that fits (the last message, a pasted thread, a file or URL named earlier) and say in one line what you used. Else, when a page open in Orca's browser in the current workspace fits, read it through the `orca-cli` skill (`orca tab list` without `--worktree all`) and say in one line which page you used; when there is no Orca, no open page there, or the page does not fit, skip this step without mentioning Orca, the browser or the skipped steps. Else the whole reply is one line that asks for the text, and nothing else.

**Document (pdf, docx, pptx, xlsx):** convert it with `markitdown <file>` first; in a converted spreadsheet `NaN` marks an empty cell: read it as blank, not as a value.

## 1. Read the text

Mark, in the source:

- **Cold spots:** cold, formal or demanding wording.
- **Reader moments:** places to acknowledge the reader's situation or effort.
- **Hard edges:** points that must stay firm (deadlines, requirements, decisions, bad news). Softening the wording around them is fine; softening the point itself is not.

Done when every sentence is either a cold spot, a reader moment, a hard edge, or fine as it is.

## 2. Rewrite

- **Acknowledge:** name the reader's situation or feelings where the text touches them.
- **Flow:** add conversational transitions between ideas.
- **Open and close:** add an opening and closing that suit the medium (a message gets a greeting; a doc section may need neither).
- **Requests over commands:** turn commands into requests. For an optional action, suggest it ("you might consider"). For a required action, ask clearly and give the reason ("please send it by Friday so we can review it before the release").
- **Reasons:** add the why behind each request so it feels collaborative.
- **Same language:** write in the source's language. In Thai, use the softeners native to Thai (polite particles, "รบกวน", "ช่วย...หน่อย") rather than translated English phrases.

Done when every cold spot is warmer, every hard edge still reads as firm, and a reader would take away the same message and actions as from the source.

## 3. Check

Read the draft as its recipient. It should sound genuine: plain warmth, no gushing, no exclamation-mark pile-ups, every requirement still unmistakable. Score it 1-10 privately against steps 1-2. Below 10: revise once more, or name the shortfall in the reply (the source is too thin, the source could not be read, the text cannot carry warmth without losing its point). The score stays private.

## 4. Reply

Give the result in the reply only: leave the source file as it is, unless the user asks you to change or save the file.

Reply in this shape:

```
**Rewritten:** <rewritten text>

**Changes**

- <what was softened, and why>

<follow-up question>
```

- **Changes:** one bullet per kind of change, each naming what changed and why. Add any shortfall from step 3 as a last bullet.
- **Label language:** write every fixed line, heading and label of the shape above, and the follow-up question, in the language the user asks for, else the one they write the request in, else (a bare command) the source's. The content keeps the source's language unless the user asks for another. In Thai: "ฉบับเขียนใหม่", "สิ่งที่ปรับ".
- **Sentence case:** titles, labels and bullet text capitalise only the first word and proper nouns.
- **Plain words:** simple sentences and common words.
- **Follow-up question:** when the reader could act on the result, end with one question (two sentences at most) that offers the next step, worded so a reply like "yes please" starts it.
