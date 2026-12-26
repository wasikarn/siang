#!/usr/bin/env python3
"""List the AI-writing tells a pattern can catch, with line number and section.

Usage: python3 scan.py [FILE]   (reads stdin when FILE is omitted or "-")

A first pass for step 3 and a recount for step 6 of SKILL.md, not the scan itself: a hit is a
candidate to judge (a technical sense such as "robust estimator" is fine), and most tells
(forced triads, structure, register) need a reader. Fenced and indented code blocks, blockquotes
and YAML frontmatter are skipped, since the skill rewrites prose only; the em dash count covers
editable prose only. Always exits 0 unless the input can't be read.
"""
import bisect
import re
import sys

# (section, label, pattern). Sections must exist in the skill; tests/test-section-refs.sh checks them.
# Each pattern runs once over all prose lines joined by "\n" (with re.M), so a match must stay inside one line:
# use [^\S\n] or [^\n], never \s or [^.], where the match could reach a line end.
RULES = [
    ("§14", "em dash", r"—"),
    ("§19", "curly quote", r"[“”‘’]"),
    ("§7", "AI vocabulary", r"(?i)\b(delv(e|es|ing)|tapestry|testament|underscor(e|es|ed|ing)|pivotal|intricate|interplay|meticulous(ly)?|showcas(e|es|ing)|bolster(s|ed|ing)?|garner(s|ed)?|foster(s|ed|ing)?|vibrant|crucial|seamless(ly)?|deep dive|leverag(e|es|ed|ing)|utiliz(e|es|ed|ing)|comprehensive|stakeholders)\b"),
    ("§7", "AI vocabulary (abstract sense?)", r"(?i)\b(landscape|robust)\b"),
    ("§66", "metaphor noun (literal sense is fine)", r"(?i)\b(substrates?|nexus|north stars?|flywheels?|paradigms?|wedges?)\b"),  # harness, surface, vector, primitive, scaffolding: too often literal in dev text
    ("§8", "copula avoidance", r"(?i)\b(serves|stands|functions) as\b"),
    ("§9", "negative parallelism", r"(?i)\bnot (just|only)\b|\bit['’]?s not [^.\n]{1,40}[.,;] it['’]?s\b"),
    ("§20", "chat artifact", r"(?i)\b(i hope this helps|let me know if|feel free to|certainly!|happy to help)"),
    ("§22", "sycophancy", r"(?i)\b(great (question|catch)|you['’]?re absolutely right)"),
    ("§23", "filler phrase", r"(?i)\b(in order to|due to the fact that|in the event that)\b"),
    ("§25", "generic conclusion", r"(?i)\b(in conclusion|the future looks bright)\b|โดยสรุปแล้ว|กล่าวโดยสรุป"),
    ("§27", "authority trope", r"(?i)\b(at its core|fundamentally)\b|เป็นที่ทราบกันดีว่า|ปฏิเสธไม่ได้ว่า"),
    ("§28", "signposting", r"(?i)\b(let['’]?s (dive|delve) in(to)?|here['’]?s the thing|here['’]?s what you need to know)\b"),
    ("§59", "re-explaining what the reader knows", r"(?i)\b(as you know|for context|to recap)\b|อย่างที่ทราบกันดี"),
    ("§61", "arguing with no one", r"(?i)\bsome (might|may|would) argue\b|บางคนอาจแย้งว่า"),
    ("§62", "\"the part\" as a placeholder", r"(?i)\bthe (hard|hardest|tricky|new|interesting|fun|scary|slow|real|important|surprising) part (is|was)\b|\bthe part (that|worth)\b|ส่วนที่(ยาก|น่าสนใจ|สำคัญ)คือ"),
    ("§63", "closing verdict? (check it says something new)", r"(?:^|(?<=[.!?])[^\S\n]+)(Overall|Ultimately),|โดยรวมแล้ว|ท้ายที่สุดแล้ว"),  # capital O/U at a sentence start only, so "overall latency" passes
    ("§7", "Thai AI vocabulary", r"ภูมิทัศน์|เน้นย้ำ|อย่างมหาศาล|อย่างน่าทึ่ง"),
    ("§31", "non-standard spelling", r"อัพเดท|อัพเดต|แอพ|ลิงค์|อีเมล์|ดิจิตอล|เวอร์ชั่น|ฟีเชอร์|เซสชั่น|อัพโหลด|ฟังชั่น"),
    ("§33", "connector cluster", r"อย่างไรก็ตาม|นอกจากนี้|ในขณะเดียวกัน|ทั้งนี้"),
    ("§36", "marketing calque", r"มุ่งมั่น|ประสบการณ์[^\n]{0,20}ที่ดีที่สุด|ก้าวสำคัญ"),
    ("§37", "nominalization", r"(?<!วัน)(?<!เวลา)ทำการ(?! ?[A-Za-z])|ได้ทำการ|การดำเนินการ"),  # ทำการ deploy, วันทำการ are normal Thai
    ("§40", "leaked closer", r"หวังว่า[^\n]{0,30}เป็นประโยชน์|ยินดีให้ความช่วยเหลือ"),
    ("§32.8", "formal address (fine in legal/bank letters)", r"ท่านผู้อ่าน|ท่านลูกค้า|ของท่าน|ข้าพเจ้า|กระผม"),
    ("§51", "panorama opener", r"ในยุคปัจจุบัน|ในโลกยุคใหม่"),
    ("§56", "western date/time (user-facing Thai only; internal ISO and colon times are correct)", r"\b\d{1,2}:\d{2}[^\S\n]?(AM|PM|am|pm)\b|\b\d{1,2}/\d{1,2}/\d{4}\b"),
    ("§44", "condition after the main clause? (check order)", r"จะ[^\n]{1,40}?(?:[ก-๛A-Za-z0-9]|[A-Za-z0-9] )เมื่อ(?!ไหร่|ไร(?!้|ก็ตาม)|วาน|เช้า|คืน(นี้|ที่แล้ว|ก่อน|วาน)?(?![ก-๛])|กี้|ก่อน)"),
    ("§57", "apology size", r"ขออภัยอย่างสูง"),
    ("§70", "dummy-subject frame? (มันเป็น...ที่จะ)", r"มันเป็น[^\s]{1,30}?ที่จะ"),  # no space in the gap: "มันเป็น service ที่จะปิด" points back to a real thing
    ("§57", "stock reassurance", r"ไม่ต้อง(กังวล|ห่วง)"),
    ("§59", "echo-back of the customer's message", r"แจ้ง(มา)?ว่า[^\n]{0,80}ใช่(ไหม|มั้ย)(คะ|ครับ)"),
    ("§53", "Thai numeral before an English noun", r"(สอง|สาม|สี่|ห้า|หก|เจ็ด|แปด|เก้า|สิบ|หนึ่ง)[ ]+[A-Za-z]"),  # write 2 skill ตัว as "2 ตัว" or "skill 2 ตัว"
    # ใบ after a count of an English tech noun that §53 gives another classifier (VM ใหม่ 3 ใบ → 3 เครื่อง); real ใบ nouns
    # (บัตร 2 ใบ, ใบเสร็จ 3 ใบ) have no tech noun before the count.
    ("§53", "classifier ใบ on a tech noun", r"(?i)(?<![A-Za-z])(VMs?|servers?|instances?|containers?|pods?|nodes?|hosts?|machines?|databases?|DBs?|clusters?|functions?|tokens?)(?:[^\S\n]*(?:ใหม่|อีก))?[^\S\n]*\d+[^\S\n]*ใบ"),
    ("§58", "zero-width character", r"[\u200b\u200c\u200d\ufeff]"),
    ("§40", "particle slip (ค่ะ for คะ)", r"((?<!ช)นะ|(?<!ผ้า)ไหม|มั้ย|หรือเปล่า)ค่ะ"),
    # ทั้ง + number, unless the letters after it make another word: สามารถ, ห้าม (ม not followed by a vowel or tone
    # mark, so ทั้งห้ามี fires), สี่เหลี่ยม, หกล้ม, เก้าอี้, สามี (ี), สามัญ/สามัคคี (ั), ห้าง (ง, same mark rule, so
    # ทั้งสามงาน fires), สี่แยก, สามเณร. Or a number before a classifier or time unit. Pass: ทั้งสอง (both), ที่ห้า
    # (ordinal), หนึ่งใน, ตัวหนึ่ง, สองสามวัน (a few). A number before an English noun (ห้า PR) is the §53 cue.
    ("§56", "quantity in Thai number words", r"ทั้ง(สาม|สี่|ห้า|หก|เจ็ด|แปด|เก้า|สิบ)(?!ารถ|[มง](?![ะ-ฺ็-๎])|เหลี่ยม|ล้ม|อี้|ี|ั|แยก|เณร)|(?<!ที่)(?<!ทั้ง)(?<!สอง)(?<!สาม)(?<!สี่)(?<!ห้า)(สอง|สาม|สี่|ห้า|หก|เจ็ด|แปด|เก้า|สิบ)(ข้อ|คำ|ตัว|คน|ครั้ง|รอบ|อัน|แหล่ง|ชิ้น|เรื่อง|บรรทัด|ส่วน|ขั้น|แบบ|วัน|ชั่วโมง|นาที|วินาที|สัปดาห์|เดือน|ปี|เท่า|ประโยค|ย่อหน้า|รายการ|หัวข้อ|เคส|จุด|ชุด|กลุ่ม|ระดับ|เครื่อง|ชื่อ|ไฟล์|หน้า|งาน|ภาพ|รูป|เล่ม|ทีม|ทาง|ชั้น|ปัจจัย|ท่าน|อย่าง|แห่ง|ด้าน|ฝ่าย|หมวด|สาขา|ประเทศ|กรณี)"),
]
COMPILED = [(s, label, re.compile(p, re.M)) for s, label, p in RULES]
FENCE = re.compile(r"\s*(`{3,}|~{3,})(.*)")
QUOTE, INDENT = re.compile(r" {0,3}>"), re.compile(r"( {4}|\t)")
INLINE_CODE = re.compile(r"(`+)(?!`).*?(?<!`)\1(?!`)")
HEADING = re.compile(r"#{1,6}\s")
BREAK = re.compile(r"[\x00.!?;:,()|]")
WORDISH, LATIN = re.compile(r"[A-Za-zก-ฮ]"), re.compile(r"[A-Za-z]+")
THAI_WORD, THAI_ONLY = re.compile(r"[ก-ฮเ-ไ][ก-ๅ็-๎]+"), re.compile(r"[ก-๎]+")
CODE = "\x00"  # stands in for removed inline code: a token boundary for the repeated-word cue only
# Thai words that repeat in normal sentences (ทั้ง X ทั้ง Y, เสร็จแล้ว merge แล้ว); the repeated-word cue skips them.
THAI_REPEATABLE = set("แล้ว ได้ อยู่ ไว้ ด้วย และ หรือ ที่ ก็ ทั้ง ยิ่ง ทีละ ไม่ จะ ให้ ของ ใน กับ เป็น คือ ว่า ไป มา "
                      "เลย นี้ นั้น ก่อน ต่อ เอง อีก ครับ ค่ะ คะ นะ".split())
# The next-but-one Thai repeat "จะทิ้ง row ทิ้ง" counts only when the first word is a verb after one of these words;
# otherwise a compound ending in the later word (นอกจาก A จาก B, ตั้งค่า env ค่า, ไม่ได้เปิด flag เปิด) is normal Thai.
# An adjacent repeat (นอกจาก จาก, ตั้งค่า ค่า) is a typo either way and needs no auxiliary.
AUX_PREFIXES = tuple("จะ ก็ ยัง ให้ ต้อง ควร กำลัง เคย".split())
# Lowest prose chars per heading in the repo's own docs is 331 (GLOSSARY.md: 995 over 3); the 5-heading PR draft
# in tests/fixtures/humanize has 137. Inline code is not counted.
HEADING_MIN, CHARS_PER_HEADING = 3, 250


def prose_lines(text):
    """Yield (line_no, line) for prose only: skip YAML frontmatter, code blocks and blockquotes."""
    lines = text.splitlines()
    i = 0
    if lines and lines[0].strip() == "---":
        for j in range(1, len(lines)):
            if lines[j].strip() == "---":
                i = j + 1
                break
    fence = None  # (char, length) of the open fence: only a bare run as long or longer closes it
    quiet = True  # previous line blank or protected, so a 4-space/tab line starts indented code
    for n in range(i, len(lines)):
        line = lines[n]
        m = FENCE.match(line)
        if fence:
            if m and m.group(1)[0] == fence[0] and len(m.group(1)) >= fence[1] and not m.group(2).strip():
                fence = None
            quiet = True
            continue
        if m:
            fence, quiet = (m.group(1)[0], len(m.group(1))), True
            continue
        # shortcut: a 4-space list continuation paragraph after a blank line is skipped as code too,
        # a top-level fence indented 4+ spaces opens a fence (so a fence nested in a list stays
        # protected), and a lazy blockquote continuation line (no ">") is scanned; upgrade to a real
        # Markdown parser if any of these hides or invents tells.
        if QUOTE.match(line) or (quiet and INDENT.match(line)):
            quiet = True
            continue
        quiet = not line.strip()
        yield n + 1, INLINE_CODE.sub(CODE, line)  # inline code (any backtick run) is not prose


def repeated_words(line):
    """Yield the span of a word typed twice: "the the"; a Thai word that ends the chunk right before it
    ("ระบบลบ ลบ"); or, one chunk later, a verb that ends a chunk after an AUX_PREFIXES word ("จะทิ้ง row ทิ้ง").
    Accepted miss: the same slip without an auxiliary ("ผมทิ้ง row ทิ้ง"). Sentence punctuation and inline code
    break the run."""
    for seg in BREAK.split(line):
        toks = seg.split()
        for i, a in enumerate(toks):
            for j in (i + 1, i + 2):
                if j >= len(toks):
                    break
                b = toks[j]
                if j == i + 2 and not WORDISH.search(toks[i + 1]):  # an arrow or symbol is not a word between
                    hit = False
                elif j == i + 1 and LATIN.fullmatch(b):
                    hit = a.lower() == b.lower() and b.lower() not in ("that", "had")
                elif THAI_WORD.fullmatch(b) and b not in THAI_REPEATABLE:  # ๆ (U+0E46) never matches
                    suffix = a.endswith(b) and len(a) > len(b) and THAI_ONLY.fullmatch(a)
                    hit = (a == b or suffix) if j == i + 1 else suffix and a[:-len(b)].endswith(AUX_PREFIXES)
                else:
                    hit = False
                if hit:
                    yield " ".join(toks[i:j + 1])


def scan(text):
    """Return (line_no, section, label, match) hits in line order; on one line, repeated words come first,
    then rules in RULES order, then the §29 heading cue."""
    hits, headings, chars, starts, nos, prose, pos = [], [], 0, [], [], [], 0
    for no, line in prose_lines(text):
        hits.extend((no, "§53", "repeated word", found) for found in repeated_words(line))
        line = line.replace(CODE, "")
        if HEADING.match(line):
            headings.append(no)
        else:
            chars += len(line.strip())
        starts.append(pos)
        nos.append(no)
        prose.append(line)
        pos += len(line) + 1
    joined = "\n".join(prose)  # one finditer per rule instead of one per rule per line
    for sec, label, rx in COMPILED:
        for m in rx.finditer(joined):
            assert "\n" not in m.group(0), (sec, m.group(0))  # a pattern crossed a line; see the RULES comment
            hits.append((nos[bisect.bisect_right(starts, m.start()) - 1], sec, label, m.group(0)))
    if len(headings) >= HEADING_MIN and chars < CHARS_PER_HEADING * len(headings):
        hits.append((headings[0], "§29", "many headings for a short text (§54 in Thai)", f"{len(headings)} headings, {chars} chars of prose"))
    return sorted(hits, key=lambda h: h[0])  # stable: keeps the per-line order above


def main():
    src = sys.argv[1] if len(sys.argv) > 1 else "-"
    try:
        text = sys.stdin.buffer.read().decode("utf-8") if src == "-" else open(src, encoding="utf-8").read()  # UTF-8 whatever the locale
    except (OSError, UnicodeDecodeError) as e:
        print(f"scan: cannot read {src}: {e}", file=sys.stderr)
        sys.exit(2)
    hits = scan(text)
    for no, sec, label, found in hits:
        print(f"L{no}: {sec} {label}: {found}")
    dashes = sum(1 for h in hits if h[1] == "§14")
    print(f"{len(hits)} candidate(s); em dashes: {dashes}")


if __name__ == "__main__":
    main()
