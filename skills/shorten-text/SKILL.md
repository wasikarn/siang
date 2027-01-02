---
name: shorten-text
description: Use when cutting a text's word count by about half while keeping its meaning, order and voice, and reporting the count and what was cut.
disable-model-invocation: true
---

# Shorten text

Cut the given text to about half its words. The leading word is **lean**: every word that stays earns its place, and the text keeps its own order, voice and format. (To reorder around the main point in an executive tone, `/executive-summary` is the tool.)

Which skill fits and what to pair it with: `references/playbook.md`. The calls, checks and fallbacks: `references/runbook.md`. Open the section you need.

**Nothing given** (the request came with no text, file or URL; when it came with one, skip this paragraph and add no line about what you used): use content already in this conversation that fits (the last message, a pasted thread, a file or URL named earlier) and say in one line what you used. Else, when a page open in Orca's browser in the current workspace fits, read it through the `orca-cli` skill (`orca tab list` without `--worktree all`) and say in one line which page you used; when there is no Orca, no open page there, or the page does not fit, skip this step without mentioning Orca, the browser or the skipped steps. Else the whole reply is one line that asks for the text, and nothing else.

**Document (pdf, docx, pptx, xlsx):** convert it with `markitdown <file>` first; in a converted spreadsheet `NaN` marks an empty cell: read it as blank, not as a value. When a field you keep for other rows is blank in one row, say so in a few words ("stock not listed") instead of dropping it, and never write it as 0.

## 1. Note the starting point

- **Count:** count the source with `sed -e '/^ *|[-:| ]*$/d' -e 's/|/ /g' -e 's/NaN//g' -e 's/Unnamed: [0-9]*//g' <file> | wc -w`, which leaves out Markdown table pipes, separator rows and `NaN`. Thai has no spaces between words, so count Thai with `sed -e '/^ *|[-:| ]*$/d' -e 's/ *| *//g' -e 's/NaN//g' -e 's/Unnamed: [0-9]*//g' <file> | wc -m` and say "characters" instead of "words" everywhere below.
- **Core message:** write down, for yourself, the points a reader must still get from the shortened text.

Done when you have the count and the core message.

## 2. Cut

Target 50% fewer words. Work through these in order:

- **Repeats:** keep each point once, in its strongest wording.
- **Filler:** cut filler phrases ("in order to" → "to", "the fact that", "it is important to note").
- **Qualifiers:** cut qualifiers the claim stands without.
- **Examples:** drop an example when the point is already clear; when several make the same point, keep the strongest one.
- **Explanations:** compress a long explanation into a short summary of it.
- **Same ask:** a question stays a question and a request still asks for the same thing: "let me know if the room is free" becomes "Is the room free?", not "Book the room".

Done when every item of the core message is still there and the next cut would remove one of them.

## 3. Measure

Count the shortened text the same way as the source. Compare it with the core message from step 1, item by item.

Done when you have both counts and every core-message item is confirmed present.

## 4. Check

Score the result 1-10 privately against steps 2-3. Below 10: cut or restore once more, or name the shortfall in the reply (the source is already lean, too short to cut, the source could not be read). The score stays private.

## 5. Reply

Give the result in the reply only: leave the source file as it is, unless the user asks you to change or save the file.

Reply in this shape:

```
**New word count:** Y (Z% reduction)
**Shortened:** <shortened text>
**Original:** X words

**What was cut**
- <category of cuts>
```

- **Not shorter:** when the shortened text has as many words as the source or more, the first line reads "**New word count:** Y (not shorter than the X-word original)" instead.
- **What was cut:** one bullet per category from step 2 that you used (repeats, filler, qualifiers, examples, explanations). Add any shortfall from step 4 as a last bullet.
- **Label language:** write every fixed line, heading and label of the shape above, and the follow-up question, in the language the user asks for, else the one they write the request in, else (a bare command) the source's. The content keeps the source's language unless the user asks for another. In Thai: "จำนวนคำใหม่: Y (ลดลง Z%)" (not shorter: "จำนวนคำใหม่: Y (ไม่สั้นกว่าต้นฉบับ X คำ)"), "ฉบับย่อ", "ต้นฉบับ: X คำ" ("ตัวอักษร" instead of "คำ" when you counted characters), "สิ่งที่ตัดออก"; the categories: "ส่วนที่ซ้ำ", "คำฟุ่มเฟือย", "คำขยาย", "ตัวอย่าง", "คำอธิบาย".
- **Sentence case:** titles, labels and bullet text capitalise only the first word and proper nouns.
- **Plain words:** simple sentences and common words.
- **Follow-up question:** when the reader could act on the result, end with one question (two sentences at most) that offers the next step, worded so a reply like "yes please" starts it.
