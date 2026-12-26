# whats-in-this Playbook

Decides when a product breakdown image fits and which way to make it. `../SKILL.md` wins over this file. The calls are in the [Runbook](runbook.md). `/<name>` marks a skill the user types; an agent offers it and does not start it.

## 1. Is this the right skill?

| Situation | Use |
|---|---|
| What a product is made of, as an image | this skill |
| A quick read of a page or document: a 2-sentence overview and up to 5 takeaways | `/summarize-as-text` |
| A diagram of a system, a flow or a comparison | the **svg-infographic** skill, where installed |
| Whether an ingredient is safe, healthy or good | a sourced answer in text; this image shows function only |

The name can mislead: "what is in this document?" is a summary, not this skill.

## 2. Choose the approach

| Sign | Path |
|---|---|
| Label photo | read every word; list the ones you cannot read and ask before drawing |
| Product name only | the brand's own page first, then a retailer; keep the link |
| An image tool in the session (Codex `imagegen`) | one prompt with the full spec, then read every word on the result |
| No image tool | HTML to PNG (R2) |
| A long ingredient list | smaller cards and a taller page; no ingredient is dropped |

## 3. Combine with other tools

| Need | Lead | Gives way or skip |
|---|---|---|
| The product image | this skill's own spec | the **svg-infographic** skill, where installed: its scope leaves out illustration-heavy graphics |
| Card text | the short role lines of step 2 | the **humanize** skill: labels are not prose |
| The list sits in a PDF or a sheet | `markitdown` (R1) | |

## 4. Stop

Done when R2's image shows every ingredient, spelled as on the source. No list found: ask for one and stop; never fill in a typical recipe.
