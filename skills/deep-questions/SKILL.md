---
name: deep-questions
description: Use when writing 5 open-ended questions (assumptions, implications, experience, alternatives, gaps) to help the user think deeply about a topic or text.
disable-model-invocation: true
---

# Deep questions

Write 5 questions that help the user think deeply about the given topic or content. The leading word is **Socratic**: each question opens a line of thought the user follows themselves, with no single right answer. (To be questioned live about your own plan or design, `/mattpocock-skills:grilling` is the tool.)

Which skill fits and what to pair it with: `references/playbook.md`. The calls, checks and fallbacks: `references/runbook.md`. Open the section you need.

**Nothing given** (the request came with no text, file or URL; when it came with one, skip this paragraph and add no line about what you used): use content already in this conversation that fits (the last message, a pasted thread, a file or URL named earlier) and say in one line what you used. Else, when a page open in Orca's browser in the current workspace fits, read it through the `orca-cli` skill (`orca tab list` without `--worktree all`) and say in one line which page you used; when there is no Orca, no open page there, or the page does not fit, skip this step without mentioning Orca, the browser or the skipped steps. Else the whole reply is one line that asks for the topic or text, and nothing else.

**Document (pdf, docx, pptx, xlsx):** convert it with `markitdown <file>` first; in a converted spreadsheet `NaN` marks an empty cell: read it as blank, not as a value.

## 1. Find the point

Pin these down:

- **Core point:** the main idea or argument.
- **Ask:** what the author wants readers to believe or do.
- **Why:** why it matters.
- **Scope:** what it covers, and its limits.
- **Connections:** broader topics it touches, when there are any.

Done when you can state the core point in one sentence and name at least one claim the content treats as given.

## 2. Write the questions

One question of each type:

- **Challenge assumptions:** what the content takes for granted.
- **Explore implications:** if this is true, what follows.
- **Connect to experience:** how it relates to the user's own life or work.
- **Consider alternatives:** the strongest counter-argument or another view.
- **Identify gaps:** what the content leaves unanswered.

Each question is Socratic: open-ended, invites personal reflection, and leads somewhere worth exploring. Each one names a specific claim, example or term from the content, so it could only be asked about this content.

Done when all 5 types are covered, each question passes both tests above, and no two questions point at the same idea.

## 3. Check

- Same language as the source.

Score the set 1-10 privately against steps 1-2. Below 10: revise once more, or name the shortfall in a line after the questions (the source is too thin, the source could not be read, the topic is too narrow for one of the types). The score stays private.

## 4. Reply

```
**Questions to think about**

1. **Challenge assumptions:** <question>

2. **Explore implications:** <question>

3. **Connect to experience:** <question>

4. **Consider alternatives:** <question>

5. **Identify gaps:** <question>
```

- **Label language:** write every fixed line, heading and label of the shape above, and the follow-up question, in the language the user asks for, else the one they write the request in, else (a bare command) the source's. The content keeps the source's language unless the user asks for another. In Thai: "คำถามชวนคิด", "ท้าทายสมมติฐาน", "มองผลที่ตามมา", "เชื่อมกับประสบการณ์", "ลองมองทางเลือกอื่น", "หาช่องว่าง".
- **Sentence case:** headings and labels capitalise only the first word and proper nouns.
- **Plain words:** simple sentences and common words.
- **Follow-up question:** when useful, end with one question (two sentences at most) that offers the next step, such as talking one question through together, worded so a reply like "yes please" starts it.
