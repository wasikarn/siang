# creative-writing Playbook

Decides when fiction help fits and which job to open first. The steps of each job are in `../playbooks/`. `../SKILL.md` wins over this file. The calls are in the [Runbook](runbook.md). `/<name>` marks a skill the user types; an agent offers it and does not start it.

## 1. Is this the right skill?

| Situation | Use |
|---|---|
| Fiction: premise, character, scene, structure, style | this skill |
| Dev or tech text that reads machine-written; its meaning stays | the **humanize** skill |
| Website copy | the **copy-taste** skill, where installed |
| The skeleton of an essay: thesis, sections, points | `/create-outline` |
| Text that must sound like one person, from that person's samples | the **personal-voice** skill |
| 5 questions to think about a topic or text alone | `/deep-questions` |

The user typed this skill, so run it. When another row fits better, say so in the follow-up question and leave the choice to them.

## 2. Choose the approach

| The user says | Start with |
|---|---|
| "I have an idea" | premise; when they already have one sentence they like, go to scene |
| "It feels flat" | ask nothing: read the passage. No want in the character: character. Nothing changes in the scene: structural problem |
| "Chapter 7 does not work" | structural problem, before any new prose |
| "Make it better" on finished prose | style exploration on one short passage, not a rewrite of all of it |
| "Continue this" | scene, with the bible taken from the existing text |
| A blurb, a synopsis, an outline of the story | chores |

An ongoing project: start from the bible of the last run when the user gives it, and offer to save the new one to a file they name.

## 3. Combine with other tools

| Need | Lead | Gives way or skip |
|---|---|---|
| Thai narration | siang's Thai pattern files, read in step 3 (R1) | a full **humanize** run: it is for dev and tech text and cuts voice, rhythm and repetition that fiction uses on purpose |
| The writer's own prose voice | their chapters in the bible, as the comparison point | the **personal-voice** skill: its checks measure chat, PR, email and post samples |
| An essay about the story | `/create-outline` | chores |
| Themes to think over | `/deep-questions` on the draft | |

## 4. Stop

Done when the drafts are in the reply with one line marked most alive. Stop there: the writer picks. Do not write the next chapter, and do not merge the variations, unless asked.
