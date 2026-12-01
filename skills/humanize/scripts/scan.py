#!/usr/bin/env python3
"""List the AI-writing tells a pattern can catch, with line number and section.

Usage: python3 scan.py [FILE]   (reads stdin when FILE is omitted or "-")

A first pass for step 3 and a recount for step 6 of SKILL.md, not the scan itself: a hit is a
candidate to judge (a technical sense such as "robust estimator" is fine), and most tells
(forced triads, structure, register) need a reader. Fenced and indented code blocks, blockquotes
and YAML frontmatter are skipped, since the skill rewrites prose only; the em dash count covers
editable prose only. Always exits 0 unless the input can't be read.
"""
import re
import sys

# (section, label, pattern). Sections must exist in the skill; tests/test-section-refs.sh checks them.
RULES = [
    ("§14", "em dash", r"—"),
    ("§19", "curly quote", r"[“”‘’]"),
    ("§7", "AI vocabulary", r"(?i)\b(delv(e|es|ing)|tapestry|testament|underscor(e|es|ed|ing)|pivotal|intricate|interplay|meticulous(ly)?|showcas(e|es|ing)|bolster(s|ed|ing)?|garner(s|ed)?|foster(s|ed|ing)?|vibrant|crucial|seamless(ly)?|deep dive|leverag(e|es|ed|ing)|comprehensive|stakeholders)\b"),
    ("§7", "AI vocabulary (abstract sense?)", r"(?i)\b(landscape|robust)\b"),
    ("§8", "copula avoidance", r"(?i)\b(serves|stands|functions) as\b"),
    ("§9", "negative parallelism", r"(?i)\bnot (just|only)\b|\bit['’]?s not [^.]{1,40}[.,;] it['’]?s\b"),
    ("§20", "chat artifact", r"(?i)\b(i hope this helps|let me know if|feel free to|certainly!|happy to help)"),
    ("§22", "sycophancy", r"(?i)\b(great (question|catch)|you['’]?re absolutely right)"),
    ("§23", "filler phrase", r"(?i)\b(in order to|due to the fact that|in the event that)\b"),
    ("§25", "generic conclusion", r"(?i)\b(in conclusion|the future looks bright)\b|โดยสรุปแล้ว|กล่าวโดยสรุป"),
    ("§27", "authority trope", r"(?i)\b(at its core|fundamentally)\b|เป็นที่ทราบกันดีว่า|ปฏิเสธไม่ได้ว่า"),
    ("§28", "signposting", r"(?i)\b(let['’]?s (dive|delve) in(to)?|here['’]?s the thing|here['’]?s what you need to know)\b"),
    ("§59", "re-explaining what the reader knows", r"(?i)\b(as you know|for context|to recap)\b|อย่างที่ทราบกันดี"),
    ("§61", "arguing with no one", r"(?i)\bsome (might|may|would) argue\b|บางคนอาจแย้งว่า"),
    ("§62", "\"the part\" as a placeholder", r"(?i)\bthe (hard|hardest|tricky|new|interesting|fun|scary|slow|real|important|surprising) part (is|was)\b|\bthe part (that|worth)\b|ส่วนที่(ยาก|น่าสนใจ|สำคัญ)คือ"),
    ("§63", "closing verdict? (check it says something new)", r"(?:^|(?<=[.!?])\s+)(Overall|Ultimately),|โดยรวมแล้ว|ท้ายที่สุดแล้ว"),  # capital O/U at a sentence start only, so "overall latency" passes
    ("§7", "Thai AI vocabulary", r"ภูมิทัศน์|เน้นย้ำ|อย่างมหาศาล|อย่างน่าทึ่ง"),
    ("§31", "non-standard spelling", r"อัพเดท|อัพเดต|แอพ|ลิงค์|อีเมล์|ดิจิตอล|เวอร์ชั่น|ฟีเชอร์|เซสชั่น|อัพโหลด|ฟังชั่น"),
    ("§33", "connector cluster", r"อย่างไรก็ตาม|นอกจากนี้|ในขณะเดียวกัน|ทั้งนี้"),
    ("§36", "marketing calque", r"มุ่งมั่น|ประสบการณ์[^\n]{0,20}ที่ดีที่สุด|ก้าวสำคัญ"),
    ("§37", "nominalization", r"(?<!วัน)(?<!เวลา)ทำการ(?! ?[A-Za-z])|ได้ทำการ|การดำเนินการ"),  # ทำการ deploy, วันทำการ are normal Thai
    ("§40", "leaked closer", r"หวังว่า[^\n]{0,30}เป็นประโยชน์|ยินดีให้ความช่วยเหลือ"),
    ("§32.8", "formal address (fine in legal/bank letters)", r"ท่านผู้อ่าน|ท่านลูกค้า|ของท่าน|ข้าพเจ้า|กระผม"),
    ("§51", "panorama opener", r"ในยุคปัจจุบัน|ในโลกยุคใหม่"),
    ("§56", "western date/time (user-facing Thai only; internal ISO and colon times are correct)", r"\b\d{1,2}:\d{2}\s?(AM|PM|am|pm)\b|\b\d{1,2}/\d{1,2}/\d{4}\b"),
    ("§44", "condition after the main clause? (check order)", r"จะ[^\n]{1,40}?[ก-๛A-Za-z0-9]เมื่อ(?!ไหร่|ไร(?!้|ก็ตาม)|วาน|เช้า|คืน(นี้|ที่แล้ว|ก่อน|วาน)?(?![ก-๛])|กี้|ก่อน)"),
    ("§57", "apology size", r"ขออภัยอย่างสูง"),
    ("§57", "stock reassurance", r"ไม่ต้อง(กังวล|ห่วง)"),
    ("§59", "echo-back of the customer's message", r"แจ้ง(มา)?ว่า[^\n]{0,80}ใช่(ไหม|มั้ย)(คะ|ครับ)"),
    ("§53", "Thai numeral before an English noun", r"(สอง|สาม|สี่|ห้า|หก|เจ็ด|แปด|เก้า|สิบ|หนึ่ง)[ ]+[A-Za-z]"),  # write 2 skill ตัว as "2 ตัว" or "skill 2 ตัว"
    ("§58", "zero-width character", r"[\u200b\u200c\u200d\ufeff]"),
    ("§40", "particle slip (ค่ะ for คะ)", r"((?<!ช)นะ|(?<!ผ้า)ไหม|มั้ย|หรือเปล่า)ค่ะ"),
]
COMPILED = [(s, label, re.compile(p)) for s, label, p in RULES]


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
        m = re.match(r"\s*(`{3,}|~{3,})(.*)", line)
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
        if re.match(r" {0,3}>", line) or (quiet and re.match(r"( {4}|\t)", line)):
            quiet = True
            continue
        quiet = not line.strip()
        yield n + 1, re.sub(r"(`+)(?!`).*?(?<!`)\1(?!`)", "", line)  # inline code (any backtick run) is not prose


def scan(text):
    hits = []
    for no, line in prose_lines(text):
        for sec, label, rx in COMPILED:
            for m in rx.finditer(line):
                hits.append((no, sec, label, m.group(0)))
    return hits


def main():
    src = sys.argv[1] if len(sys.argv) > 1 else "-"
    text = sys.stdin.buffer.read().decode("utf-8") if src == "-" else open(src, encoding="utf-8").read()  # UTF-8 whatever the locale
    hits = scan(text)
    for no, sec, label, found in hits:
        print(f"L{no}: {sec} {label}: {found}")
    dashes = sum(1 for h in hits if h[1] == "§14")
    print(f"{len(hits)} candidate(s); em dashes: {dashes}")


if __name__ == "__main__":
    main()
