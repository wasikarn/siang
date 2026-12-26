---
name: executive-summary
description: Use when rewriting content in a short, direct executive tone (bottom line up front) and reporting how many words it saved.
disable-model-invocation: true
---

# Executive summary

Rewrite the given content in a short, direct executive tone. The leading word is **BLUF** (bottom line up front): assume the reader stops after the first sentence, so that sentence carries the point.

Which skill fits and what to pair it with: `references/playbook.md`. The calls, checks and fallbacks: `references/runbook.md`. Open the section you need.

**Nothing given** (the request came with no text, file or URL; when it came with one, skip this paragraph and add no line about what you used): use content already in this conversation that fits (the last message, a pasted thread, a file or URL named earlier) and say in one line what you used. Else, when a page open in Orca's browser in the current workspace fits, read it through the `orca-cli` skill (`orca tab list` without `--worktree all`) and say in one line which page you used; when there is no Orca, no open page there, or the page does not fit, skip this step without mentioning Orca, the browser or the skipped steps. Else the whole reply is one line that asks for the content, and nothing else.

**Document (pdf, docx, pptx, xlsx):** convert it with `markitdown <file>` first; in a converted spreadsheet `NaN` marks an empty cell: read it as blank, not as a value. When a field you keep for other rows is blank in one row, say so in a few words ("stock not listed") instead of dropping it, and never write it as 0.

## 1. Find the point

Pin these down from the source before writing:

- **Core point:** the main idea or argument.
- **Ask:** what the author wants readers to believe or do.
- **Why:** why it matters to the reader, the "so what?".
- **Scope:** what the content covers, and its limits.

Done when you can state the core point and the ask in one sentence each.

## 2. Rewrite

- **BLUF:** open with the core point and its "so what?".
- **Recommendation first:** put each recommendation before the arguments behind it.
- **Plain claims:** state claims directly, without hedges (might, perhaps, arguably, it seems, somewhat).
- **Tight wording:** shorten wordy phrases ("in order to" → "to") and cut words that carry no meaning. Target up to 60% fewer words than the source, with the core point, ask and scope intact.
- **Bullets when they scan better:** use short bullets only when the source suits them (lists, options, parallel points). Start each bullet with a short bold label, then the explanation.
- **Same language:** write in the source's language.

Done when every rule above holds and nothing the core point, ask or scope needs was cut.

## 3. Check

Score the draft 1-10 against step 2, privately. Below 10: rewrite once more, or name the shortfall in the reply's note (the source is too thin, the source could not be read, the content cannot meet the request). The score stays private.

## 4. Reply

Count words on the source and on the rewrite with `sed -e '/^ *|[-:| ]*$/d' -e 's/|/ /g' -e 's/NaN//g' -e 's/Unnamed: [0-9]*//g' <file> | wc -w`, which leaves out Markdown table pipes, separator rows and `NaN`. Thai has no spaces between words, so count Thai with `sed -e '/^ *|[-:| ]*$/d' -e 's/ *| *//g' -e 's/NaN//g' -e 's/Unnamed: [0-9]*//g' <file> | wc -m` and say "characters" instead of "words".

Reply in this shape, in the source's language:

```
I've shortened the content and focused on key concepts. Z% fewer words (X vs. Y).

**Rewritten text**

<rewritten text>

<follow-up question>
```

- **Not shorter:** when the rewrite has as many words as the source or more, the first line reads "This is already short; the rewrite is not shorter (X vs. Y words)." instead.
- **Note line:** include it when the source is long enough for the count to mean something. Add any shortfall from step 3 to it.
- **Sentence case:** titles, labels and bullet labels capitalise only the first word and proper nouns.
- **Plain words:** simple sentences and common words.
- **Follow-up question:** when the reader could act on the content, end with one question (two sentences at most) that offers the next step, worded so a reply like "yes please" starts it.
