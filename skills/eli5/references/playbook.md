# eli5 Playbook

Decides when a picture page is right. It is a skill of its own, not a second name for `/explain-simply`: the output is an HTML page. `../SKILL.md` wins over this file. The calls are in the [Runbook](runbook.md). `/<name>` marks a skill the user types; an agent offers it and does not start it.

## 1. Is this the right skill?

| Situation | Use |
|---|---|
| A topic for someone who knows nothing about it, as an HTML page with big pictures | this skill |
| An explanation a 5-year-old could follow, as text under 200 words | `/explain-simply` |
| An idea that one everyday comparison explains, with nothing that moves or connects | `/explain-simply`: a picture adds little there |
| One written lesson for an adult who keeps the real terms | `/break-it-down` |
| Learning over several sessions, with lesson files and records kept | `/mattpocock-skills:teach`, where installed |
| A diagram of a system, a flow or a comparison | the **svg-infographic** skill, where installed |
| What a product is made of, as an image | `/whats-in-this` |

The user typed this skill, so run it. When another row fits better, say so in the follow-up question and leave the choice to them.

## 2. Choose the approach

| Topic | Page |
|---|---|
| A thing | one big labelled picture |
| A process | the same object changing over a few pictures, left to right or top to bottom |
| A comparison | two pictures side by side, drawn the same way |
| An abstract idea | one everyday object that stands for it, used on the whole page |
| The words after `/eli5` are an instruction ("in easy Thai"), not a topic | the conversation so far is the topic |

A label names what is in the picture. When a picture needs a paragraph, draw a simpler picture.

## 3. Combine with other tools

| Need | Lead | Gives way or skip |
|---|---|---|
| Show it in an Orca chat | `orca-native-chat:orca-chat-visuals`; its page rules (theme colours, no outer card, no `100vh`) win there | a loose file path |
| Drawing | inline SVG you write | the **canvas-design** and **frontend-design** skills, where installed: earlier versions of this skill loaded them and dropped them again |
| Words | few enough that no polish is needed | the **humanize** skill |

## 4. Stop

Done when R1 passes and someone new to the topic can say what each picture shows. One page is the output: no text version beside it unless asked.
