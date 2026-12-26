# thai-pua-repair Playbook

Decides whether private-use glyphs are the fault, and whether to fix the text or the PDF. `../SKILL.md` wins over this file. The calls are in the [Runbook](runbook.md). `/<name>` marks a skill the user types; an agent offers it and does not start it.

## 1. Is this the right skill?

| Situation | Use |
|---|---|
| Text taken from a Thai PDF has broken tone marks or vowels | this skill |
| A quick read of a page or document: a 2-sentence overview and up to 5 takeaways | `/summarize-as-text` |
| A requested Thai recap (สรุป) of a meeting, document or work session, with decisions, next steps and open points | the **thai-summary** skill |
| Dev or tech text that reads machine-written; its meaning stays | the **humanize** skill |
| A scanned or image-only PDF: no text comes out | read the page images, or OCR with the `pdf` skill where installed |
| Thai in the right letters but split by spaces or in the wrong order | not this fault; the script finds nothing to map |
| Whole text in Latin or symbol characters | a font with no usable text map: read the page images |

Run the check in R1 first. It takes one command and says yes or no.

## 2. Choose the approach

| The user wants | Path |
|---|---|
| To read, quote, search or summarise the text | fix the text (R1); the PDF stays as it is |
| Copy, search or a RAG index to work on the PDF itself | R1, then repair the PDF (R2) |
| Many PDFs | R1's check on each, then only the ones with exit 1 or 2 |
| Text already extracted, no PDF | R1 from its second call |

## 3. Combine with other tools

This skill goes first, before any summary, rewrite or index of the text.

| Need | Lead | Gives way or skip |
|---|---|---|
| Get text from a PDF for this check | `pdftotext -enc UTF-8` | `markitdown` is fine too: it keeps the private-use characters, so the check works on its output |
| Summarise the repaired text | the **thai-summary** skill or `/summarize-as-text` | on the unrepaired text |
| Spelling or wording | the **humanize** skill, only when the user asks for an edit | this skill changes glyphs, never words |

## 4. Stop

Done when the check on the fixed text exits 0, and for a repaired PDF R2's two comparisons are equal. Exit 0 on the first check ends the job: say that this is not the fault. Leave unmapped characters in place and list them; do not guess.
