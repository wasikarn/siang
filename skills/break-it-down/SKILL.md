---
name: break-it-down
description: Use when teaching a concept step by step, from basics up, with examples, key insights, common misconceptions and a self-check.
disable-model-invocation: true
---

# Break it down

Teach the given concept or content so the learner understands it, not just reads it. The leading word is **scaffolding**: each idea rests on one the learner already has, and the support comes away once the idea stands.

Which skill fits and what to pair it with: `references/playbook.md`. The calls, checks and fallbacks: `references/runbook.md`. Open the section you need.

The learner is an adult who keeps the real terms: name each technical term and define it in plain words where it first appears. (For a child-level version in under 200 words, `/explain-simply` is the tool.)

**Nothing given** (the request came with no text, file or URL; when it came with one, skip this paragraph and add no line about what you used): use content already in this conversation that fits (the last message, a pasted thread, a file or URL named earlier) and say in one line what you used. Else, when a page open in Orca's browser in the current workspace fits, read it through the `orca-cli` skill (`orca tab list` without `--worktree all`) and say in one line which page you used; when there is no Orca, no open page there, or the page does not fit, skip this step without mentioning Orca, the browser or the skipped steps. Else the whole reply is one line that asks for the concept or content, and nothing else.

**Document (pdf, docx, pptx, xlsx):** convert it with `markitdown <file>` first; in a converted spreadsheet `NaN` marks an empty cell: read it as blank, not as a value.

## 1. Map the ground

Pin these down:

- **Core point:** the main idea or argument.
- **Ask:** what the author wants the learner to believe or do.
- **Why:** why it matters.
- **Scope:** what it covers, and its limits.
- **Prerequisites:** what the learner must already know.
- **Stumbling blocks:** where learners usually get stuck or go wrong.
- **Facts to look up:** what a status, flag or error means, and any advice that changes a live system. Read the primary source (the spec, the vendor's docs, `--help`) for each before you write.

Done when the prerequisites and stumbling blocks are each a concrete list, and each fact to look up was read in a source this session or is marked as from memory; the reply says which in one line at the end, before the follow-up question.

## 2. Plan the order

- **Basics first:** what the learner needs before anything else, and the simplest true version of the concept.
- **Building blocks:** the pieces in the order each one needs the last, one concept at a time.

Done when every concept in the plan uses only prerequisites and earlier concepts.

## 3. Write

- **The basics:** the prerequisite the learner most likely lacks, then the simplest version of the concept.
- **Building from there:** one concept at a time, in the planned order, each with an analogy to something familiar and a concrete example.
- **Key insights:** the core "aha", opening with "The key insight is...".
- **Common misconceptions:** the stumbling blocks from step 1, each opening with "A common misconception is..." and followed by what is actually true.
- **Why this matters:** why it matters, how it connects to things the learner knows, and when they would use it.
- **Check your understanding:** 2-3 things the learner can answer or do to test themselves, opening with "You'll know you understand when...".
- **Same language:** write in the source's language.

## 4. Check

Score the lesson 1-10 privately against steps 1-3. Below 10: revise once more, or name the shortfall in a line at the end (the source is too thin, the source could not be read, the topic needs hands-on practice text alone cannot give). The score stays private.

## 5. Reply

```
**The basics**
<foundational concept>

**Building from there**
<step-by-step explanation with examples>

**Key insights**
<the core aha>

**Common misconceptions**
<what people often get wrong, and what is true>

**Why this matters**
<real-world relevance>

**Check your understanding**
<self-check criteria>
```

- **Label language:** write every fixed line, heading and label of the shape above, and the follow-up question, in the language the user asks for, else the one they write the request in, else (a bare command) the source's. The content keeps the source's language unless the user asks for another. In Thai: "พื้นฐาน", "ต่อยอดทีละขั้น", "หัวใจของเรื่อง", "เรื่องที่มักเข้าใจผิด", "ทำไมเรื่องนี้สำคัญ", "เช็คความเข้าใจ"; the fixed openings of step 3: "หัวใจของเรื่องคือ...", "หลายคนเข้าใจผิดว่า...", "คุณเข้าใจเรื่องนี้แล้วเมื่อ...".
- **Sentence case:** headings and labels capitalise only the first word and proper nouns.
- **Plain words:** simple sentences and common words around the technical terms.
- **Follow-up question:** end with one question (two sentences at most) that offers the next step, such as a practice exercise or the next concept up, worded so a reply like "yes please" starts it.
