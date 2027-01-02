---
name: creative-writing
description: Use when helping with fiction in Thai or English (premise, character, scene, structural fix, style exploration or chores) and returning drafts for the writer to react to.
disable-model-invocation: true
---

# Creative writing

Help the user with a piece of fiction: a premise, a character, a scene, a structural problem, a style experiment, or a chore around the story. The leading word is **material**: every draft is raw material the writer reacts to, keeps a line from, and steers with. The writer holds the vision and the final choice; you bring speed, craft and options.

Which skill fits and which job to start with: `references/playbook.md`. The calls, checks and fallbacks: `references/runbook.md`. Open the section you need.

## 1. Build the bible

Write a short **bible** (a production bible, the story's ground rules) before drafting anything. Pull each field from what the user gave:

- **Genre and tone:** with a comparison point ("a slow-burn mystery in the vein of ...").
- **Setting:** place, time, and the rules of the world.
- **Themes:** the territory the story keeps returning to.
- **Existing text:** chapters, notes or character sheets already written, when the project is ongoing.
- **Avoid list:** habits the writer wants kept out. When the user gives none, aim for the defaults: plain, concrete prose; feelings shown through action and subtext; scenes that open on a character doing something; one time layer per scene.

When a field is missing, pick the likeliest value, state it in the assumptions line of the reply, and continue. The writer corrects it on the next turn.

Done when every field holds a value, given or assumed.

## 2. Do the job

Match the request to one job below, open its playbook at `playbooks/<job>.md`, copy its steps into the task list, then run them. A request that spans several runs them in order.

- **Premise** (`playbooks/premise.md`): the user wants a premise.
- **Character** (`playbooks/character.md`): the user wants a character worked out.
- **Scene** (`playbooks/scene.md`): the user wants a scene drafted.
- **Structural problem** (`playbooks/structural-problem.md`): the story has a structural problem.
- **Style exploration** (`playbooks/style-exploration.md`): the user wants to try styles on a passage.
- **Chores** (`playbooks/chores.md`): outlines, transitions, synopses, back-cover blurbs, scene summaries.
- **Warm-up** (`playbooks/warm-up.md`): the user gives a topic or nothing at all.

**The unexpected:** when the drafts feel competent but conventional, or the user asks for something different, add one alternative that breaks form: second person, a list, a letter, reverse order, a single sentence.

Done when the job's output is complete and every draft honours the bible.

## 3. Check

- **Language:** write in the user's language. Thai fiction follows siang's Thai rules: read [`../humanize/patterns-thai.md`](../humanize/patterns-thai.md) and [`../humanize/patterns-thai-structure.md`](../humanize/patterns-thai-structure.md), and keep the register the story calls for (dialogue may be colloquial; narration keeps its grammar).
- **Bible:** every draft keeps the tone, setting and avoid list.
- **Specific:** each draft carries at least one concrete detail that belongs only to this story.

Score the set 1-10 privately against steps 1-2. Below 10: revise once more, or name the shortfall in the reply (the source is too thin, the source could not be read, the request fights the bible). The score stays private.

## 4. Reply

Reply in this shape:

```
**Assumed:** <one line: the bible fields you filled in yourself>

<the job's output, each variation under a short bold label>

**Most alive:** <the one line, image or idea worth building on, and why>

**Ideas file:** <unused ideas, images, lines or character details worth keeping for later>

<follow-up question>
```

- **Assumed:** drop the line when the user gave every field.
- **Most alive:** pick one. The next turn builds on what the writer keeps, so point at the strongest seed.
- **Ideas file:** a short list the writer can paste into a running file of unused ideas; drop it when nothing is left over.
- **Label language:** write every fixed line, heading and label of the shape above, and the follow-up question, in the language the user asks for, else the one they write the request in, else (a bare command) the source's. The story itself stays in the language the user wants it in. In Thai: "สิ่งที่สมมติไว้", "จุดที่น่าต่อยอดที่สุด", "คลังไอเดีย".
- **Sentence case:** headings and labels capitalise only the first word and proper nouns.
- **Follow-up question:** end with one question (two sentences at most) that offers the next step, such as expanding the most alive seed, worded so a reply like "yes please" starts it.
