---
name: create-outline
description: Use when turning content into a structured essay outline (thesis, numbered sections, supporting points, conclusion) in under 300 words.
disable-model-invocation: true
---

# Create an outline

Turn the given content into a structured essay outline. The leading word is **thesis**: the outline hangs from one central claim, and every section and point earns its place by supporting it.

Which skill fits and what to pair it with: `references/playbook.md`. The calls, checks and fallbacks: `references/runbook.md`. Open the section you need.

Content given: outline what the author wrote (a reverse outline). Only a topic or a brief given: outline the essay that should be written on it, and say so in the reply's note.

**Nothing given** (the request came with no text, file or URL; when it came with one, skip this paragraph and add no line about what you used): use content already in this conversation that fits (the last message, a pasted thread, a file or URL named earlier) and say in one line what you used. Else, when a page open in Orca's browser in the current workspace fits, read it through the `orca-cli` skill (`orca tab list` without `--worktree all`) and say in one line which page you used; when there is no Orca, no open page there, or the page does not fit, skip this step without mentioning Orca, the browser or the skipped steps. Else the whole reply is one line that asks for the content or topic, and nothing else.

**Document (pdf, docx, pptx, xlsx):** convert it with `markitdown <file>` first; in a converted spreadsheet `NaN` marks an empty cell: read it as blank, not as a value.

## 1. Find the thesis

Pin these down:

- **Core point:** the main idea or argument.
- **Ask:** what the author wants readers to believe or do.
- **Why:** why it matters.
- **Scope:** what the content covers, and its limits.

Done when you can state the thesis in one sentence.

## 2. Map the flow

- **Sections:** the major sections or shifts in topic, in order.
- **Support:** the arguments behind each main point.
- **Evidence:** the type each argument rests on (data, examples, expert opinion, logic).

Done when every paragraph or passage of the source belongs to one section.

## 3. Build the outline

- **Thesis on top:** the primary idea, in one sentence.
- **3-5 main sections:** group related points; give each a descriptive heading.
- **2-3 supporting points per section:** each a complete phrase that makes a claim ("Remote teams ship faster with written specs"), never a bare topic word ("Specs").

Done when every section has 2-3 supporting points and each one supports the thesis.

## 4. Find the close

- **Tie-back:** how the conclusion returns to the thesis.
- **Action:** any call to action or implication.
- **So what:** why the argument matters to the reader, in one sentence.

## 5. Check

- Under 300 words in total. Thai has no spaces between words, so for Thai count with `wc -m` and stay under about 1,000 characters.
- Same language as the source.

Then score the outline 1-10 privately against steps 1-4. Below 10: revise once more, or name the shortfall in the note (the source is too thin to fill 3 sections, the source could not be read, the content has no clear argument). The score stays private.

## 6. Reply

Reply in this shape:

```
**Thesis statement:** <one sentence>

**I. <section heading>**
  A. <supporting point>
  B. <supporting point>

**II. <section heading>**
  ...

**Conclusion:** <tie-back to the thesis, and the so what>
```

- **Note:** one line after the outline for a topic-only outline or any shortfall from step 5.
- **Label language:** write every fixed line, heading and label of the shape above, and the follow-up question, in the language the user asks for, else the one they write the request in, else (a bare command) the source's. The content keeps the source's language unless the user asks for another. In Thai: "ประโยค thesis", "บทสรุป".
- **Sentence case:** headings and points capitalise only the first word and proper nouns.
- **Plain words:** simple sentences and common words.
- **Follow-up question:** when the reader could act on it, end with one question (two sentences at most) that offers the next step, such as drafting one section, worded so a reply like "yes please" starts it.
