# Third-party notices

siang adapts rules and examples from the MIT-licensed projects below. Where each source is
used is listed in `skills/humanize/references.md`, "Sources adapted". Examples that were close
adaptations of a source's own examples were replaced with fresh ones on 2026-11-09. No kien-thai exemplar passage (third-party writing) was copied.

## chakrit/kien-thai

- Project: https://github.com/chakrit/kien-thai (read at commit 3695c889a23538e97ddae45c53e8b894730b41f5)
- Used for: Thai discourse frames and structure rules (`patterns-thai-structure.md` §43-§52),
  surface grammar slips (§53), headings (§54), and marked additions to §31-§40, §55, §56 and §58.
- Files read: `skills/kien-thai/SKILL.md`, `references/ai-tells.md`, `references/grammar.md`,
  `references/style-rules.md`, `references/register.md`, `references/craft.md`.

```
MIT License

Copyright (c) 2026 Chakrit Wichian

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

## Boom-Vitt/claude-thai-skills

- Project: https://github.com/Boom-Vitt/claude-thai-skills (read at commit f584fb4cf420107c0e8feff63b412e7a88988927)
- Used for: pronouns (§55), dates and times (§56), apology and promises (§57), hidden characters
  (§58), and marked additions to §38-§40 and the cue sheet.
- Files read: `skills/thai-translate/SKILL.md`, `skills/thai-customer-service/SKILL.md`,
  `skills/thai-social-caption/SKILL.md`, `skills/thai-text-processing/SKILL.md`,
  `skills/thai-date-format/SKILL.md`, `skills/thai-resume/SKILL.md`, `skills/thai-id-validate/SKILL.md`,
  `AGENTS.md`.

```
MIT License

Copyright (c) 2026 Vittawat (Boom-Vitt)

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

## blader/humanizer

- Project: https://github.com/blader/humanizer (v2.7.0, commit a2ace14, reached method-harness on
  2026-06-10; checked against HEAD 0ef9fe5bc3572734fd3ae6c448fe00a30cd5dcf0; §59-§61 follow its v3.1.0;
  §62-§64 follow main at a32f24407364c74c812b43c15926d638bee1e072, read 2026-12-01)
- Used in: universal patterns §1-§30 (`skills/humanize/patterns-universal.md`, `cue-sheet.md`):
  pattern titles, order and structure, from v2.7.0. §59-§61 and the step-6 re-scan and dropped-fact
  check in `skills/humanize/SKILL.md` follow v3.1.0. §62-§64 and a few watch-list additions follow
  4.0.0 plus unreleased changes, paraphrased with siang's own examples. The job playbooks in
  `skills/humanize/playbooks/` (2026-12-12) follow the same commit's file mode, reply and informal-text
  notes and rewrite-problem issue form, in siang's own words. Its rule text, before/after examples and the worked example
  in `examples.md` were copied until 2026-11-09, when they were rewritten in siang's own words. A
  scratch script run on 2026-11-09 against the four upstream sources (humanizer, kien-thai,
  claude-thai-skills and the Wikipedia page) found no shared run of six or more words outside the
  §1-§30 titles, section labels, the tell phrases and word lists a rule quotes, and source names;
  the script is not in this repository. This credit was missing until then.

```
MIT License

Copyright (c) 2025 Siqi Chen

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

## Wikipedia: Signs of AI writing

The universal patterns follow the structure of
https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing (WikiProject AI Cleanup), directly and
through blader/humanizer. Wikipedia text is CC BY-SA 4.0
(https://creativecommons.org/licenses/by-sa/4.0/). Example passages quoted from that
page were replaced with fresh ones on 2026-11-09, so no CC BY-SA text remains in this MIT
repository; §7's word list still credits the page as its source.

**Git history.** Commits before `27feec4` (2026-11-09) still contain short example passages quoted
from that page, and the humanizer text described above. Those passages are © Wikipedia contributors,
https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing, licensed CC BY-SA 4.0
(https://creativecommons.org/licenses/by-sa/4.0/); they stay under that license wherever the old
commits are used, and are not covered by siang's MIT license. Commits before `6d5fb22` (siang 0.1.11,
2026-11-09) also still carry text copied from humanizer v2.7.0 (runs of up to 49 words) and kien-thai;
that text is covered by their MIT notices above.

## anthropics/claude-plugins-community eli5

- Project: https://github.com/anthropics/claude-plugins-community/tree/main/eli5 (read at commit
  863e70dc7cff21a2facc749e40a7ecd1a5d19833, 2026-12-14). Author Thariq Shihipar; the plugin's `plugin.json` declares
  `"license": "MIT"` and the plugin ships no LICENSE file of its own (the repository root LICENSE is Apache-2.0).
- Used for: `skills/eli5/SKILL.md` keeps the upstream skill's one-line instruction verbatim; the delivery,
  language and "Nothing given" rules are siang's own.

```
MIT License

Copyright (c) Thariq Shihipar

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

## ClaudeWorld guide G06: Creative Writing & Storytelling

- Page: https://claude-world.com/guides/g06-creative-writing/ (read 2026-12-03; no license stated).
- Used for: the techniques taught in `skills/creative-writing/SKILL.md` (a story bible first, character voice
  interviews, scene emotional targets, options for structural problems, style lenses, the unexpected alternative,
  an avoid list, reacting to drafts, delegating chores, an ideas file, a warm-up). The skill's wording and examples
  are siang's own; no passage or example from the page was copied.

## cursor/plugins pstack

- Project: https://github.com/cursor/plugins/tree/main/pstack (plugin 0.15.51, read 2026-12-04 and 2026-12-12). MIT License,
  Copyright (c) 2026 Lauren Tan.
- Used for: cue row #14 in `skills/humanize/cue-sheet.md` and the English fix list in §14 (an em dash becomes a period or a comma, no colon or
  parentheses), following its `unslop` skill. From the same skill (read 2026-12-12): §65-§68 in
  `skills/humanize/patterns-universal.md` (colon connectors, metaphor nouns, one idea per sentence, adverbs in place of a
  number), the single spaced hyphen in §14, the bold lead-in exemption in §16, `utilize` in §7 and the
  another-project test in `grit.md`; the rule-by-rule mapping is in `skills/humanize/references.md`. `skills/technical-writing/SKILL.md` step 3 only points to the installed
  plugin's file; no pstack text is copied into siang.

## Thai translation and second-language research (§37, §47, §50, §69-§72)

- Sources: Kenny & Satthachai (2018, *Meta*); a Royal Society of Thailand seminar summary on Thai in translation
  (2004); Prasithrathsint (1997); Pongpairoj & Mallikamas (2004, วารสารอักษรศาสตร์); Kawtrakul (2002, ACL
  Anthology W02-1207); Leenakitti & Pongpairoj (2019, *PASAA*); Wongthanet, Todd & Pojanapunya (*Languages in
  Contrast*); SEACrowd (arXiv 2406.10118). Read 2026-12-12; no license stated for any of them.
- Used for: the findings behind §69-§72 in `skills/humanize/patterns-thai-structure.md`, the additions to §37, §47 and
  §50, and `skills/humanize/playbooks/thai-structure.md`. Full citations and what each supports are in
  `skills/humanize/references.md`. Only numbers and short Thai fragments are quoted; the rules and examples are
  siang's own.
