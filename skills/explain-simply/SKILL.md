---
name: explain-simply
description: Use when explaining complex content so a 5-year-old could follow it (ELI5), with everyday analogies, in under 200 words.
disable-model-invocation: true
---

# Explain simply

Turn complex content into an explanation a 5-year-old could follow. The leading word is **ELI5** (explain like I'm five): every word is one a young child knows, and every abstract idea becomes something they can see or touch.

Which skill fits and what to pair it with: `references/playbook.md`. The calls, checks and fallbacks: `references/runbook.md`. Open the section you need.

**Nothing given** (the request came with no text, file or URL; when it came with one, skip this paragraph and add no line about what you used): use content already in this conversation that fits (the last message, a pasted thread, a file or URL named earlier) and say in one line what you used. Else, when a page open in Orca's browser in the current workspace fits, read it through the `orca-cli` skill (`orca tab list` without `--worktree all`) and say in one line which page you used; when there is no Orca, no open page there, or the page does not fit, skip this step without mentioning Orca, the browser or the skipped steps. Else the whole reply is one line that asks for the content or topic, and nothing else.

**Document (pdf, docx, pptx, xlsx):** convert it with `markitdown <file>` first; in a converted spreadsheet `NaN` marks an empty cell: read it as blank, not as a value.

## 1. Find the point

Pin these down from the source:

- **Core point:** the main idea or argument.
- **Ask:** what the author wants readers to believe or do.
- **Why:** why it matters.
- **Scope:** what the content covers, and its limits.

Done when you can state the core point in one sentence a child could repeat.

## 2. Spot the hard parts

List, for yourself:

- **Jargon:** technical terms and specialised words.
- **Assumed knowledge:** what the source expects the reader to know already.

Done when every jargon term and every assumed piece of knowledge is on the list.

## 3. Make it concrete

For each item on the list, find a stand-in from a child's world:

- **Everyday places:** the playground, the kitchen, the family, school.
- **Things to hold:** toys, boxes, food, building blocks for abstract ideas.
- **Cause and effect:** "when this happens, that happens".

Done when every list item has a stand-in, and at least one stand-in is a full analogy that carries the core point.

## 4. Rewrite

- **Plain words:** swap each jargon term for its stand-in or a common word. When the term itself is the subject (the user asked what "an API" is), name it once, then explain it in plain words.
- **One idea per sentence:** short sentences, active voice, present tense.
- **Plain claims:** state things directly, without hedges (might, perhaps, arguably).
- **Same language:** write in the source's language. In Thai, use everyday Thai words a child hears at home.

## 5. Check

Check the draft against these limits:

- 3-5 short paragraphs.
- Under 200 words. Thai has no spaces between words, so for Thai count with `wc -m` and stay under about 700 characters.
- At least one concrete analogy.
- Every word is one a 5-year-old knows, except a term the user asked about, named once, and the real terms in the list of a "go on" answer (step 6).

Then score it 1-10 privately against steps 1-4. Below 10: rewrite once more, or name the shortfall in a line after the explanation (the source is too thin, the source could not be read, the idea cannot shrink to this size without losing its core). The score stays private.

## 6. Reply

- The explanation itself, in sentence case, with no heading needed.
- Any shortfall from step 5, in one line after it.
- **"Go on" after an earlier answer:** keep the same analogy, add its next characters, and stay under the same limit. Then add a short list outside the limit, one line per character: the character and the real term it stands for.
- **Follow-up question:** when the reader could act on it, end with one question (two sentences at most) that offers the next step, such as going one level deeper, worded so a reply like "yes please" starts it.
