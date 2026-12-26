# personal-voice Playbook

Decides when a measured voice is worth it, which samples count, and what runs before and after. `../SKILL.md` wins over this file. The calls are in the [Runbook](runbook.md). `/<name>` marks a skill the user types; an agent offers it and does not start it.

## 1. Is this the right skill?

| Situation | Use |
|---|---|
| Text that must sound like one person, from that person's samples | this skill |
| Dev or tech text that reads machine-written; its meaning stays | the **humanize** skill |
| The user's own draft reads cold or blunt | `/friendly-tone` |
| Someone else's message needs an answer, and there is no draft yet | `/suggest-replies` |
| A doc a reader uses to finish a task: README, how-to, reference, runbook, ADR, release note | the **technical-writing** skill |
| Fiction: premise, character, scene, structure, style | `/creative-writing` |
| "Make it sound natural", with no samples and no profile | the **humanize** skill |

## 2. Choose the approach

| Sign | Path |
|---|---|
| A saved profile exists and fits the genre | start at step 4 with it; its samples are still needed for the check (R2) |
| 3 or more samples in the target genre | the full steps (R1, R2) |
| 1 or 2 samples | go on, profile marked _provisional_ |
| Samples of another genre only | use them for word choice and punctuation, not length; say so in the reply |
| Samples in both Thai and English | measure (R1) each language as its own set: mixed medians describe neither |
| Samples of someone else | only for a text that person will see and approve; never to pass as them |

## 3. Combine with other tools

Order: content first, then voice, then polish.

| Need | Lead | Gives way or skip |
|---|---|---|
| Content of a doc | the **technical-writing** skill first; voice only on its prose paragraphs | voice in steps, tables and reference entries |
| Warmer than the user's usual text | `/friendly-tone` first, then this skill | softeners that are not in the profile |
| Last pass for machine tells | the **humanize** skill, with the profile passed as the writing sample | it gives way to every habit in the profile, dashes included in English; run R2 again after it |
| A short chat reply | step 5 already reads for tells | **humanize** |

## 4. Stop

Done when every miss in R2 is fixed or explained in the reply. Do not chase a 100% match: a text that repeats every habit in 3 lines is a parody. A miss that the facts force (a name, a longer sentence) is explained, not fixed.
