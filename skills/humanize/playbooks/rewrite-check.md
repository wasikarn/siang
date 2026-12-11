# Checking a rewrite that went wrong

For a source and its rewrite (from this skill or any other tool) when the user says the rewrite is off or asks for it to be checked.

1. **Both texts.** Get the source and the rewrite. With the rewrite alone, ask for the source: facts cannot be checked without it.
2. **Sort each problem into one kind:** a tell survived, a fact was added, dropped or changed, or text that was fine got changed.
   Done when: every changed span of the rewrite is sorted or marked fine.
3. **Survived tells.** Run `scan.py` on the rewrite, read it against `cue-sheet.md`, then look for the four tells a first rewrite leaves (`SKILL.md` step 6: §9, §60, §10, §15).
4. **Facts.** List every fact, number, name, date, qualifier and ranking in the source and mark each kept, changed, dropped or added in the rewrite. An added fact goes (§32.1, Tier 1); a dropped one comes back unless a pattern called for the cut.
5. **Over-edits.** Check each changed span against Detection Guidance in `patterns-universal.md` (Not a tell, Signs a person wrote it). A change no tell called for goes back to the source wording.
6. **Corrected rewrite.** Apply steps 3-5 and run `SKILL.md` step 6 on the result.

**Reply:** the problems grouped by the three kinds, each with the span from the rewrite and its fix, then the corrected rewrite.
