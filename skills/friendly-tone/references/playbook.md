# friendly-tone Playbook

Decides when warmth is the fix, and how much. `../SKILL.md` wins over this file. The calls are in the [Runbook](runbook.md). `/<name>` marks a skill the user types; an agent offers it and does not start it.

## 1. Is this the right skill?

| Situation | Use |
|---|---|
| The user's own draft reads cold or blunt | this skill |
| Someone else's message needs an answer, and there is no draft yet | `/suggest-replies` |
| Text that must sound like one person, from that person's samples | the **personal-voice** skill |
| Dev or tech text that reads machine-written; its meaning stays | the **humanize** skill |
| The same text at about half its length, with its order and voice kept | `/shorten-text` |

The user typed this skill, so run it. When another row fits better, say so in the follow-up question and leave the choice to them.

## 2. Choose the approach

| Sign | Path |
|---|---|
| A request to a colleague | the reason beside each ask; the deadline stays as written |
| Bad news or a refusal | the decision in the first lines, then the care; warmth never hides the "no" |
| A reply to an upset customer | what happens next, before the sympathy |
| A review comment | the change you want stays plain; soften the frame, not the request |
| Thai | particles and `รบกวน`; one per request is enough |
| A file | rewrite only the part the user means (R1), in the reply; the file stays as it is unless the user asks to change or save it |
| Text that is already warm | return it with one line saying so |

## 3. Combine with other tools

| Need | Lead | Gives way or skip |
|---|---|---|
| Warmer replies to a message | `/suggest-replies`: its third option is the careful one | this skill, unless a draft exists |
| Warm and in the user's voice | this skill, then the **personal-voice** skill | a softener the profile does not have goes |
| Last pass | the **humanize** skill, which cuts stock warmth ("feel free to") | it must not cool the text again: the reasons and thanks tied to a fact stay |
| Website copy | the **copy-taste** skill, where installed | this skill |

## 4. Stop

Done when R2 shows the same facts and no stock phrase, and the recipient would do the same things as before. The user sends it: do not.
