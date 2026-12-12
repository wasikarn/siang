# References (extends SKILL.md)

> Sources + glossary for the Thai-specific patterns (§31-§42 and §53-§58 in `patterns-thai.md`, §43-§52 and §69-§72 in `patterns-thai-structure.md`) and the universal patterns (§1-§30, §59-§68). No need to load this file to apply a pattern; load it when you must verify a transliteration or cite a source.

---

## Reference

This kit extends [Wikipedia:Signs of AI writing](https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing), maintained by WikiProject AI Cleanup, by way of [blader/humanizer](https://github.com/blader/humanizer), with 32 Thai-specific top-level patterns (§31-§42 and §53-§58 in `patterns-thai.md`: terminology & calque, anti-fabrication, connectives, register matrix, code-switching tells, AI-leaked closers, grammar slips, headings, pronouns, dates, apologies, hidden characters; §43-§52 and §69-§72 in `patterns-thai-structure.md`: sentence and paragraph structure) and a Thai-register foundation (§0).

### Sources adapted (MIT)

- **[blader/humanizer](https://github.com/blader/humanizer)**, MIT, Copyright (c) 2025 Siqi Chen. The universal catalog (`patterns-universal.md` §1–§30 and `cue-sheet.md`): pattern titles and order come from its v2.7.0, which reached method-harness in June 2026 and was not credited until 2026-11-09; much of the rule text was copied from it until then. §59–§61 (re-explaining what the reader already knows, punchline closers and fragment runs, arguing with no one) and the step-6 re-scan and dropped-fact check in `SKILL.md` follow its v3.1.0. §62 ("the part" as a placeholder), §63 (closing verdicts) and §64 (repeated sentence openings), the watch-list additions to §7, §8, §18, §20, §28, §29 and §60, and the informal-writing guard in Detection Guidance follow its main branch as read on 2026-12-01 (commit a32f24407364c74c812b43c15926d638bee1e072: 4.0.0 plus the unreleased #318 and #338; §64 dates from its 2.9.2). The three job playbooks (`playbooks/`, 2026-12-12) follow the same commit: the whole-file reading and section report follow its file mode, the reply check and informal-text guard follow its section F and Voice notes, and the rewrite check sorts problems into the kinds its rewrite-problem issue form names; a 2026-12-12 check of the playbook text against its skill file and readme at a32f244 found no shared run of six or more words. Its 4.0.0 change that lets a rewrite add a detail the model believes true was not taken: siang's anti-fabrication rule (§32.1, Tier 1) still drops any fact the source does not hold. The rule wording and examples are now siang's own, paraphrased from the sources: a scratch script run on 2026-11-09 (not in the repo) found no run of six or more words shared with humanizer, kien-thai, claude-thai-skills or the Wikipedia page, apart from the §1–§30 titles, section labels, the tell phrases and word lists a rule quotes, and source names. A second check on 2026-12-01 compared the text added that day with humanizer at a32f244 and Wikipedia revision 1388199657 and found the same: no shared run of six or more words beyond quoted tell phrases.
- **[chakrit/kien-thai](https://github.com/chakrit/kien-thai)**, MIT, Copyright (c) 2026 Chakrit Wichian. The seven discourse frames and supporting structure rules (`patterns-thai-structure.md` §43–§52), surface grammar slips (§53), headings (§54), and the additions marked "Adapted from chakrit/kien-thai" in §31, §32.4, §33, §37, §38, §39.2, §39.4, §40, §46, §47, §53, §54, §55, §56 and §58; the Thai cues in cue rows #7, #25 and #27 come from it too but carry no marker in the table. Rules are paraphrased. A 2026-11-09 re-read found several examples that were the source's own example with one noun swapped; those were rewritten with a different sentence shape. kien-thai's exemplar passages from third-party writers were never copied. The 2026-11-09 corrections to §32.8 (`ท่าน` is formal, not royal) and §38 (`ถูก` vs `โดน`) also follow it.
- **[Boom-Vitt/claude-thai-skills](https://github.com/Boom-Vitt/claude-thai-skills)**, MIT, Copyright (c) 2026 Vittawat (Boom-Vitt). Pronouns (§55), dates and times (§56), apology and promises (§57), hidden characters (§58), and the additions marked "Adapted from Boom-Vitt/claude-thai-skills" in §31, §38, §39.1, §40 and cue row #4. Drawn from its `thai-translate`, `thai-customer-service`, `thai-social-caption`, `thai-text-processing`, `thai-date-format`, `thai-resume` and `thai-id-validate` skills. Rules are paraphrased; the dates and one pronoun pair that matched its examples were replaced on 2026-11-09. Its customer-service guidance also set the particle density for human customer replies (`register.md` §0, §40 table).
- **[cursor/plugins pstack](https://github.com/cursor/plugins/tree/main/pstack)**, MIT, Copyright (c) 2026 Lauren Tan. Cue row #14 (`cue-sheet.md`) and the English fix list in §14: the English fix for an em dash is a period or a comma, no colon or parentheses, following its `unslop` skill (0.15.51, read 2026-12-04). The Thai rule in §14 is unchanged. On 2026-12-12 (same version) the rest of `unslop` was mapped rule by rule (table below); its missing rules became §65-§68, the single spaced hyphen in §14, the bold lead-in exemption in §16, `utilize` in §7 and the another-project test in `grit.md`. Paraphrased with fresh examples; only the tell words it lists are quoted.

Full license texts: `THIRD_PARTY_NOTICES.md` at the plugin root.

### pstack `unslop` mapping (0.15.51, read 2026-12-12)

Each `unslop` rule by its stable id, with the humanize rule that covers it. "Added" means the rule went in on 2026-12-12; "conflict" means it was not added.

| unslop | Rule | humanize | Status |
|---|---|---|---|
| 3 | No trailing -ing phrases | §3 | covered |
| 5 | No vague attributions | §5 | covered |
| 7 | AI vocabulary list | §7 (all 11 words in its list) | covered |
| 8 | "is"/"has", not "serves as" | §8 | covered |
| 9 | No "not just X, but Y" | §9 | covered |
| 10 | No forced threes | §10 | covered |
| 11 | One name per thing | §11 | covered |
| 12 | No false "from X to Y" | §12 | covered |
| 13 | No em/en dashes or dash-hyphens; no parentheses in their place | §14 | covered in English (single spaced hyphen added to §14); conflict in Thai, where §14 and §45 make a space or parentheses the fix, and with a writing sample that uses dashes (`grit.md`, Voice) |
| 14 | Colon only before a list or example | §65 | added |
| 15 | Don't bold every proper noun | §15 | covered |
| 16 | No bold label restating its line | §16 | covered; its exemption for a bold lead-in ending in a period added to §16 |
| 17 | Sentence case headings | §17 | covered |
| 18 | No decorative emojis | §18 | covered |
| 19 | Straight quotes | §19 | covered |
| 20 | No chatbot phrases | §20 | covered |
| 22 | No praise or agreement openers | §22 | covered |
| 23 | Cut filler | §23 | covered |
| 24 | One hedge at most | §24 | covered (humanize sizes the one hedge to the evidence instead of fixing it as "may") |
| 25 | No generic conclusions | §25, §63 | covered |
| 26 | No abstract metaphor nouns | §66 | added; `scan.py` flags substrate, nexus, north star, flywheel, paradigm and wedge only |
| 27 | Say what it does; cut a sentence any project could hold | `grit.md` Grit Gate, §1, §4 | covered; the another-project test added to `grit.md` |
| 28 | One idea per sentence | §67 | added |
| 29 | Active voice | §13 | covered |
| 30 | Cut adverbs; give the number | §68 | added |
| 31 | Plain word, not "utilize" or "leverage" | §7, §23 | covered; `utilize` added to §7 and `scan.py` |
| 32 | No metaphor, aphorism, personified code or figurative verb | §66 (with §7 gate/quietly and §60 aphorism closers) | added |
| 33 | Whole sentences with articles and verbs; spell out arrows and abbreviations | §13 for missing actors | conflict: §18 keeps a mapping arrow (`old → new`), §47 drops a known Thai subject, Thai has no articles, Thai abbreviations keep their dots (§58), and genres A and B plus the informal-writing guard keep a writer's fragments and short forms; not added |

`scan.py` checks were prototyped on 2026-12-12 over the pstack skills and claude-config Markdown: the six nouns it flags hit 13 times, mostly in rule text that lists them; vector, primitive, harness, surface and scaffolding hit 640 times, nearly all literal (method-harness, "surface the conflict"), so they stay doc-only. No adverb, colon or sentence-length check was added: `unslop` names no word list for them.

### Cited, not copied

- thaiall.com IT dictionary (https://www.thaiall.com/itdictionary/): its large term list re-hosts the Royal Society's computer and IT terms (ภาษาไทย ภาษาสื่อ ฉบับราชบัณฑิตยสภา, 2016, pp. 421-460). No license is stated, so nothing was copied; it was used only to check the Thai spellings named in §31, and the Royal Society links below are the primary source.
- ClaudeWorld guide G06, Creative Writing & Storytelling (https://claude-world.com/guides/g06-creative-writing/, read 2026-12-03): no license is stated, so nothing was copied; `creative-writing/SKILL.md` restates its techniques in siang's own words with fresh examples. Listed in `THIRD_PARTY_NOTICES.md`.
- Wikipedia text is CC BY-SA 4.0. The universal catalog follows the page's structure; example passages quoted from it were replaced on 2026-11-09, so no CC BY-SA text remains here.

### Thai-specific references
- Royal Society of Thailand (`ราชบัณฑิตยสภา`) transliteration: https://transliteration.orst.go.th/search
- Royal Society of Thailand (`ราชบัณฑิตยสภา`) terminology: https://royalsociety.go.th/thai-translation-terminology/
- Usage evidence for §31 spellings (Firefox, Google, Apple, Microsoft, ETDA, BOT, GitHub counts, 2026-11-09): `docs/research/thai-tech-terms-2026.md` in the plugin repo
- Mozilla Thai Style Guide: https://mozilla-l10n.github.io/styleguides/th/  *(explicit "3 translation styles" framework: translate / transliterate / leave untranslated)*
- Microsoft Thai Style Guide (UI string + terminology, TBX)
- Google translation style: https://developers.google.com/style/translation
- W3C Thai Layout: https://www.w3.org/TR/thai-gap/ · https://www.w3.org/TR/thai-lreq/
- Microsoft Thai typography: https://learn.microsoft.com/en-us/typography/script-development/thai
- Thaweephol, P. & Saisuwan, P. (2021). Attitudes towards Thai-English code-switching among Thai speakers in Generation Y. *Journal of Language and Culture* 40(2), 53-78. https://so03.tci-thaijo.org/index.php/JLC/article/view/257581 (ChulaSEAL summary of the follow-on thesis, 2024: https://www.arts.chula.ac.th/chulaseal/2024/05/31/do-thai-people-really-consider-code-switching-inappropriate-and-unnatural-an-insight-into-thai-peoples-attitude-toward-code-switching/)
- Umpornpun, A. & Mongkolhutthi, P. (2022). Conversational code-switching among Thai teenage multilingual gamers: a sequential analysis. *Theory and Practice in Language Studies* 12(11). https://tpls.academypublication.com/index.php/tpls/article/view/5030 (closest published setting to "dev chat")
- **Translation-structure sources for §37 (genre limit, causatives), §47 (reference data), §50 (clause-chain note) and §69-§72**, gathered 2026-12-12. No license was shown for any of them, so nothing was copied: rules and examples are siang's own, and only numbers and short Thai fragments are quoted.
  - Kenny & Satthachai (2018), *Meta* 63(3), 604-626, doi:10.7202/1060165ar. §69: in translated legal Thai, `ถูก` at 1.62 and `ได้รับ` at 1.75 times the non-translated rate; English passives rendered unmarked 42%, marked 21%, active 26%. Evidence moderate (one legal corpus).
  - Royal Society of Thailand seminar summary, การใช้ภาษาไทยในบทแปล (2004): http://legacy.orst.go.th/?knowledges=การใช้ภาษาไทยในบทแปล. §69 (`ถูก` before a verb with a good meaning is foreign influence), §70 (`มันเป็น` / `เป็น` with a trailing clause), §72 (Thai does not favour a fronted preposition-led phrase; translations carry extra prepositions; a talk by รศ. ดร.นววรรณ พันธุเมธา). Expert opinion.
  - Prasithrathsint (1997): http://sealang.net/sala/archives/pdf8/prasithrathsint1997emergence.pdf. The qualifiers in §69 (the rejection of `ถูก` is partly prescriptive) and §37 (nominalization suits formal style; calling it a calque over-generalizes).
  - Pongpairoj & Mallikamas (2004), วารสารอักษรศาสตร์ 33(1), 69-110, doi:10.58837/CHULA.JLETTERS.33.1.4. §70 (dummy subject) and §71 (possessive over-marking; a sentence test of 136 students). Evidence low to moderate. Chansopha (2025) reports the dummy-subject frame in student writing too.
  - Kawtrakul (2002), https://aclanthology.org/W02-1207.pdf, Table 9. §47: zero anaphora about 50%, noun repetition 28-34%, pronouns 2-13%. Evidence low to moderate.
  - Leenakitti & Pongpairoj (2019), *PASAA*. §50 clause-chain note: translators restructure about half of English relative clauses. No non-translated baseline, so the note is labelled an inference.
  - Wongthanet, Todd & Pojanapunya, *Languages in Contrast*, doi:10.1075/lic.00066.won. The one-line §50 note on Thai discourse progression; a hypothesis from one abstract, not a rule.
  - SEACrowd (arXiv 2406.10118v1, Table 2): a classifier judged 34.21% of 2023-24 LLM answers in Thai natural. Cited in the §69-§72 intro as background only.
  - No usable source was found for serial verbs in place of English prepositional phrases, cause-result order, or Thai paragraph topic sentences, so the skill has no rule for them.
- Conventional Commits Thai v1.0.0: https://www.conventionalcommits.org/th/v1.0.0/  *(keeps `fix:`/`feat:` in English — tooling requirement)*

### Universal references
- Wikipedia "Signs of AI writing" (basis for §1-§30). Last re-checked 2026-12-01 at revision 1388199657 (2026-11-27): its new "shaped discussions about" and online-presence entries went into §1 and §2; false ranges stay off the page (§12), and synonym cycling (§11) and em-dash overuse (§14) stay under historical indicators. chakrit/kien-thai had only docs and process commits after 2026-11-09 (last 2026-11-13) and Boom-Vitt/claude-thai-skills no commits after 2026-10-22, so the Thai sections needed no change.
- El Attar, Dönmez, Maurer and Falenska (2026), "A Systematic Analysis of Linguistic Features in AI-Generated English Text Detection Across Domains and Models", arXiv:2606.04177: across 30 LLMs, which features give text away depends on the model and the genre. Cited by humanizer; it is why one tell proves nothing (Detection Guidance).

### Thai NLP / Code-switching References (v2.2 additions)

- **Lowphansirikul et al. (2021)** "WangchanBERTa" — Thai RoBERTa pretrained on ~78GB Thai monolingual corpus; basis for §38 code-switching tells *(arXiv:2101.09635 — 2021, arXiv preprint cs.CL, not EMNLP)*
- **Phatthiyaphaibun et al. (2023)** "PyThaiNLP: Thai Natural Language Processing in Python" — NLP-OSS 2023 workshop (co-located with EMNLP 2023, Singapore), pp. 25-36, ACL Anthology [2023.nlposs-1.4](https://aclanthology.org/2023.nlposs-1.4/), DOI 10.18653/v1/2023.nlposs-1.4, arXiv:2312.04649. Thai NLP toolkit with mixed-script tokenizers (newmm / attacut / nlpo3); used as §38 reference for tokenization-aware code-switching norms. *(Corrected 2026-07-02: the prior "PyThaiNLP 4.0 (2024)" attribution was fabricated — v4.0 was a software release, GitHub tag v4.0.0, April 2023, never a paper.)*

### Verification Tools (v2.2 additions)

- **WebFetch / WebSearch** — verify URL claim
- **context7 MCP** — verify library API
- **Glob / Grep** — verify file path
- **Google Scholar / arxiv** — verify paper claim
- **Calendar** — verify date precision

> **No empirical answer yet** (validate with your own audience): the right share of English in a Thai error message; each team's real code-switching pattern

---

## Default Thai+Tech Glossary

Canonical table lives in `patterns-thai.md` §31 — load it for the current, complete glossary. Sample rows only below, to show the shape; do not treat this file as authoritative for glossary lookups. Project-specific terms (a product's feature names and internal codenames) go in a project glossary, not here.

| Term | Internal | User-facing |
|----|----------|-------------|
| staging / develop / production | คงอังกฤษ | "ระบบทดสอบ" / (none) / "ระบบจริง" + อธิบาย |
| merge | merge | รวมโค้ด |
| declined (bank/payment) | declined (เก็บไว้ใน log เท่านั้น) | ถูกปฏิเสธ |

### Calques to avoid (selected; full list in §0 + §31)

| ❌ Calque | ✅ Better |
|-----------|-----------|
| ถือไว้ (HELD) | ยังไม่ปล่อย |
| ดัน (push) | merge |
| ระบบล้ม (down) | ระบบล่ม |
| เซสชั่น (non-standard spelling) | เซสชัน |

### Typography rules (selected; full list in §0 + §14)
- Tone and silent marks: Royal Society transliterations of English words carry no tone mark (`เวอร์ชัน`, not `เวอร์ชั่น`); the silent mark `์` (การันต์) appears only where a silent source letter is kept, as in `ซอฟต์แวร์`, `ฟิล์ม`.
- Hyphen: use `-` (ASCII U+002D), not en-dash `–`, in compounds (low priority, font-dependent)
- Em dash `—`: never in Thai prose (see §14)
- En dash `–`: number ranges only (40–60%, §31–32, `2–5 นาที`)
