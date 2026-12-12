# Thai structure

For Thai text longer than one paragraph that was translated from English or written by a model: a doc page, ADR, README, long PR description or formal letter. Such text can pass the word-level checks and still read translated, because the sentence shape is English. These steps run inside `SKILL.md` steps 1-6: step 1 below is `SKILL.md` step 1, steps 2-6 below are the structure part of `SKILL.md` step 3, and each fix lands in the `SKILL.md` step 4 draft. For a file, run this playbook as step 5 of `whole-file.md`.

The genre decides which checks apply. A formal letter is genre D written in formal register (`register.md` §0); it has its own column here because it keeps forms that plain D cuts.

| Check | B (long PR description) | D (doc, ADR, README) | Formal letter |
|---|---|---|---|
| §43 topic first, §44 condition and time first | yes | yes | yes |
| §72 preposition-led opener | yes | yes | yes |
| §69 passive | unmarked or active | unmarked or active; neutral formal `ถูก` stays (§38) | `ได้รับ`, and `ถูก` or `โดน` for an unwanted event, stay |
| §70 dummy subject | yes | yes | yes |
| §47 dropped subject, no `มัน` | yes | yes | yes |
| §71 owner left implied | yes | no | no |
| §37 nominalization and abstract causative | cut | cut; an ADR in formal register throughout keeps `การ` + verb | keep `การ` + verb where the text matches it |
| §50 clause chains (inference) | yes | yes | yes |

1. **Genre and origin.** Pick the genre from the table and say why the text is suspect: translated from English, or written by a model.
   Done when: the genre column is named and the origin is stated, or the text is found to be neither and goes back to plain `SKILL.md` steps 1-6.
2. **Order pass.** Read `patterns-thai-structure.md` §43, §44 and §72. Mark each sentence whose subject slot holds the English subject while the real topic sits after the verb (§43), each trailing `ถ้า`, `เมื่อ`, `ตอน` or `หลัง` clause (§44, `scan.py` flags trailing `เมื่อ`), and each sentence that opens on `เกี่ยวกับ`, `สำหรับ` or `ในส่วนของ` (§72).
   Done when: every sentence is marked or cleared for these three rules.
3. **Passive and dummy subject.** Mark each `ถูก`, `โดน` and `ได้รับ` (+ `การ`) passive the table's column does not keep (§69), and each `มันเป็น...ที่จะ` frame (§70; `scan.py` flags it).
   Done when: each marked passive has its recast (active, or no marker) noted, and each `scan.py` §70 hit is judged.
4. **Reference and possession.** Mark each `มัน`, `เขา` or `พวกเขา` that a dropped subject or a repeated noun would replace (§47), and in B each `ของผม`, `ของเรา`, `ของคุณ` whose owner is already clear (§71).
   Done when: each marked pronoun and possessive has its replacement noted, or is kept because the reader would lose the referent.
5. **Nominalization and causatives.** Read `patterns-thai.md` §37. Mark each `การ` + verb subject and each `X ทำให้ Y` sentence, including the feeling case (`ทำให้ทีมกังวล`), that the table's column cuts.
   Done when: each marked sentence has a verb-first recast noted, or a note that the genre keeps it.
6. **Clause chains.** Mark each noun carrying two or more `ที่` or `ซึ่ง` clauses (§50). This is an inference, not a measured tell: split a chain only when the split reads better aloud.
   Done when: every chain is split or kept with a one-word reason.

**Reply:** go back to `SKILL.md` § Reply, and add one line: `<N> sentences recast for structure: <rule numbers>`, or `structure clean` when steps 2-6 marked nothing.
