---
name: summarize-as-text
description: Use when summarizing a webpage, document or pasted text as a 2-sentence overview plus up to 5 standalone key takeaways.
disable-model-invocation: true
---

# Summarize as text

Summarize the given source as a short overview and up to 5 key takeaways. The leading word is **standalone**: a reader who never opens the source gets each takeaway in full from that one bullet.

Which skill fits and what to pair it with: `references/playbook.md`. The calls, checks and fallbacks: `references/runbook.md`. Open the section you need.

## 1. Get the source

- **Pasted text (a chat thread, notes, a transcript, code):** use it as given.
- **Document (pdf, docx, pptx, xlsx):** convert it with `markitdown <file>`; in a converted spreadsheet `NaN` marks an empty cell: read it as blank, not as a value. `markitdown` drops the comments of a `.docx`, so read them too: `python3 "${CLAUDE_SKILL_DIR}/../action-items/scripts/docx_comments.py" <file.docx>` prints each thread: its state, the text it is attached to, the comment and its replies, with ` / ` where a line ended; a later reply can change the owner or the date.
- **URL:** fetch the page with the web fetch tool available to you.
- **Page open in Orca's browser:** read it through the `orca-cli` skill.
- **Nothing given** (the request came with no text, file or URL; when it came with one, skip this paragraph and add no line about what you used): use content already in this conversation that fits (the last message, a pasted thread, a file or URL named earlier) and say in one line what you used. Else, when a page open in Orca's browser in the current workspace fits, read it through the `orca-cli` skill (`orca tab list` without `--worktree all`) and say in one line which page you used; when there is no Orca, no open page there, or the page does not fit, skip this step without mentioning Orca, the browser or the skipped steps. Else the whole reply is one line that asks for a link, a file or the text, and nothing else.

Done when you hold the source's text. When it looks cut off, elided or stuck behind a login screen, note that for the reply.

## 2. Find the point

Pin these down:

- **Core point:** the main idea or argument.
- **Ask:** what the author wants readers to believe or do.
- **Why:** why it matters.
- **Scope:** what it covers, and its limits.

Done when you can answer "What is this?" and "Why does it matter?" in one sentence each.

## 3. Pick the takeaways

Choose up to 5 that are:

- **Standalone:** clear without the source.
- **Distinct:** each a different point, never a variation of another.
- **Substantive:** facts, findings and actionable information ahead of background.

Done when every takeaway passes all three and nothing more important is left out.

## 4. Check

- **Overview:** 2 sentences at most, about 50 words.
- **Each takeaway:** about 20 words.
- Thai has no spaces between words, so for Thai count with `wc -m`: about 175 characters for the overview and about 70 per takeaway.
- Same language as the source.

Then score the summary 1-10 privately against steps 2-3. Below 10: revise once more, or name the shortfall in the note (the source was partial or behind a login, the source has little content, the format does not fit it). The score stays private.

## 5. Reply

```
**Overview**
<what this is, and why it matters>

**Key takeaways**
- **<short label>:** <standalone point>

**Comments**
<how many threads, how many are open; then what the open ones ask for, with owner and date>
```

- **Comments:** this part only for a Word file with comments, in 3 sentences at most, with the threads that change what a reader does first. A `[resolved]` thread is closed: count it, do not list it as work. When the script exits non-zero, the comments were not read: say so here. The takeaways stay about the document itself.

- **Note:** one line after the takeaways when the source was partial, behind a login, or a shortfall from step 4 applies.
- **Label language:** write every fixed line, heading and label of the shape above, and the follow-up question, in the language the user asks for, else the one they write the request in, else (a bare command) the source's. The content keeps the source's language unless the user asks for another. In Thai: "ภาพรวม", "ประเด็นสำคัญ", "Comment ในเอกสาร".
- **Sentence case:** headings and labels capitalise only the first word and proper nouns.
- **Plain words:** simple sentences and common words.
- **Follow-up question:** when the reader could act on the summary, end with one question (two sentences at most) that offers the next step, worded so a reply like "yes please" starts it.
