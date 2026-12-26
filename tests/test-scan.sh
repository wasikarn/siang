#!/usr/bin/env bash
# skills/humanize/scripts/scan.py finds the planted tells in tests/fixtures/humanize, finds nothing in plain
# prose, and skips frontmatter and code blocks. Run: bash tests/test-scan.sh
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
scan="$root/skills/humanize/scripts/scan.py"
fail=0
expect() {  # expect <label> <want> <<< text; a count ("0 candidate(s)") must start the summary line
  local out ok=0; out=$(python3 "$scan" - )
  if [[ "$2" =~ ^[0-9]+\ candidate ]]; then [[ "${out##*$'\n'}" == "$2"* ]] && ok=1
  else [[ "$out" == *"$2"* ]] && ok=1; fi
  if (( ok )); then echo "PASS $1"; else echo "FAIL $1: wanted '$2' in:"; echo "$out"; fail=1; fi
}
fixture() { cat "$root/tests/fixtures/humanize/$1.md"; }

expect "Thai notice: date/time"        "§56 western date/time"   <<< "$(fixture humanize-th-notice-planted)"
expect "Thai notice: ทำการ"             "§37 nominalization"      <<< "$(fixture humanize-th-notice-planted)"
expect "Thai release note: spelling"   "§31 non-standard spelling: อัพเดท" <<< "$(fixture humanize-th-spelling-planted)"
expect "Thai customer reply: apology"  "§57 apology size"        <<< "$(fixture humanize-th-cs-planted)"
expect "Thai PR draft: many headings"  "§29 many headings"       <<< "$(fixture humanize-th-pr-draft-planted)"
expect "Thai PR draft: repeated word"  "§53 repeated word: จะทิ้ง row ทิ้ง" <<< "$(fixture humanize-th-pr-draft-planted)"
expect "Thai PR final: clean"          "0 candidate(s)"          <<< "$(fixture humanize-th-pr-final)"
expect "English prose: em dash"        "§14 em dash"             <<< "$(cat "$root/tests/fixtures/humanize/humanize-en-prose-planted.txt")"
expect "English prose: AI vocabulary"  "§7 AI vocabulary"        <<< "$(cat "$root/tests/fixtures/humanize/humanize-en-prose-planted.txt")"
expect "§7 siang additions"           "§7 AI vocabulary"        <<< "We will leverage the cache for stakeholders."
expect "plain prose: no hits"          "0 candidate(s)"          <<< "PR #412 gates 5% of traffic. On 2026-08-30 the cohort had a 3% error rate."
expect "code block and frontmatter skipped" "0 candidate(s)" <<'MD'
---
title: notes — draft
---
Plain line.
```
x = 1  # delve — not prose
```
Another `inline — code` line.
MD
# §56 is for user-facing Thai: colon times in English or internal Thai B are correct; AM/PM and slash dates stay flagged.
expect "bare colon times not flagged"  "0 candidate(s)" <<'MD'
The job failed at 09:40.
payment-worker ค้างตอน 09:40
Deploy window is 14:30 UTC.
MD
expect "slash date still flagged"      "§56 western date/time"   <<< "Deploy window, see 10/12/2026."
expect "AM/PM still flagged"           "§56 western date/time"   <<< "ปิดระบบเวลา 1:00 AM"
# §37: ทำการ + an English verb is normal dev Thai; ได้ทำการ and การดำเนินการ still fire.
expect "ทำการ + English verb not flagged" "0 candidate(s)"     <<< "ทำการ deploy service ใหม่"
expect "ได้ทำการ still flagged"         "§37 nominalization"      <<< "ทีมได้ทำการแก้ไขแล้ว"
expect "การดำเนินการ still flagged"     "§37 nominalization"      <<< "การดำเนินการนี้ใช้เวลานาน"
# Protected regions stay byte-identical, so they are not scanned and their dashes are not counted.
expect "4-backtick fence not closed by \`\`\`" "0 candidate(s)" <<'MD'
````markdown
```
delve — inside outer fence
````
MD
expect "blockquote skipped"            "0 candidate(s)"          <<< "> delve — unchanged quotation"
expect "indented code skipped"         "0 candidate(s)" <<'MD'
Plain line.

    example = 'delve — code'
	tabbed = 'delve — code'
MD
expect "em dashes count prose only"    "1 candidate(s); em dashes: 1" <<'MD'
Prose line — with a dash.
> quoted — dash

    code — dash
````
```
fenced — dash
````
MD
expect "§59 Thai echo-back"            "§59"  <<< "รับทราบค่ะ คุณลูกค้าแจ้งว่าโอนแล้ว ใช่ไหมคะ"
expect "§57 stock reassurance"         "§57"  <<< "ไม่ต้องกังวลนะคะ เดี๋ยวแอดมินเช็กให้"
expect "§58 zero-width space"          "§58"  <<< "เปิด VPN​ก่อนนะ"
expect "§40 particle slip"             "§40"  <<< "ส่งสลิปได้ไหมค่ะ"
expect "§44 trailing เมื่อ"            "§44"  <<< "request ของ API จะช้าลงเกือบเท่าตัวเมื่อมีคนอัปโหลดรูปพร้อมกัน"
expect "§44 พอ-first sentence ok"     "0 candidate(s)" <<< "พอมีคนอัปโหลดรูปพร้อมกันเยอะ request ก็ช้าลง"
expect "§44 leading เมื่อ ok"          "0 candidate(s)" <<< "เมื่อมีคนอัปโหลดรูปพร้อมกัน request จะช้าลงเกือบเท่าตัว"
expect "§44 trailing เมื่อ after a spaced English word" "§44" <<< "ระบบจะหยุด service เมื่อ memory เกิน 80%"
expect "§44 Thai word, space, เมื่อ-sentence ok" "0 candidate(s)" <<< "ระบบจะหยุดทำงาน เมื่อวานก็หยุด"
expect "§70 dummy subject"             "§70 dummy-subject frame" <<< "มันเป็นเรื่องสำคัญที่จะต้อง backup ก่อน migrate"
expect "§70 ไปไม่ได้ที่จะ"               "§70 dummy-subject frame" <<< "มันเป็นไปไม่ได้ที่จะ deploy ช่วง code freeze"
expect "§70 controls" "0 candidate(s)" <<'MD'
ต้อง backup ก่อน migrate
backup เป็นขั้นแรกที่จะทำก่อน migrate
มันเป็น bug เก่า
มันเป็น service ที่จะปิดเดือนหน้า
MD
# Correct Thai words that contain a rule's letters must not fire (audit 2026-11-10).
expect "วันทำการ/เวลาทำการ/ที่ทำการ ok" "0 candidate(s)" <<'MD'
ระบบจะคืนเงินภายใน 3 วันทำการค่ะ
เวลาทำการ 9.00-17.00 น.
MD
expect "ที่ + ทำการ + verb still flagged" "§37 nominalization" <<< "ระบบที่ทำการติดตั้งอัตโนมัติ"
expect "§44 เมื่อไร้ still flagged"     "§44" <<< "ระบบจะล้มเมื่อไร้การเชื่อมต่อ"
expect "§44 เมื่อคืน+noun still flagged" "§44" <<< "ร้านจะคืนเงินให้เมื่อคืนสินค้าครบแล้วค่ะ"
expect "§44 เมื่อไรก็ตาม still flagged" "§44" <<< "ระบบจะแจ้งเตือนเมื่อไรก็ตามที่ CPU เกิน 80%"
expect "§44 เมื่อคืนนี้ ok"            "0 candidate(s)" <<< "ทีมจะสรุปผลที่คุยกันเมื่อคืนนี้"
expect "เมื่อไหร่/เมื่อวาน after จะ ok"  "0 candidate(s)" <<'MD'
งานนี้จะเสร็จเมื่อไหร่คะ
ทีมจะสรุปผลจากที่คุยกันเมื่อวาน
MD
expect "ชนะค่ะ/ผ้าไหมค่ะ ok"            "0 candidate(s)" <<'MD'
ทีมเราชนะค่ะ
ร้านนี้ขายผ้าไหมค่ะ
MD
expect "§31 อัพโหลด"                  "§31 non-standard spelling: อัพโหลด" <<< "ไฟล์อัพโหลดไม่ขึ้น"
expect "§31 ฟังชั่น"                   "§31 non-standard spelling: ฟังชั่น" <<< "เรียกฟังชั่นนี้ก่อน"
# Curly apostrophes, as models often emit them, still name the tell.
expect "§9 curly apostrophe"          "§9"   <<< "It’s not a refactor. It’s a rewrite."
expect "§22 curly apostrophe"         "§22"  <<< "You’re absolutely right."
expect "§28 curly apostrophe"         "§28"  <<< "Here’s the thing."
# A fence indented under a list item is still a fence: its code is protected.
expect "fence nested in a list skipped" "0 candidate(s)" <<'MD'
- Example:
    ```
    delve — code
    ```

Plain prose.
MD
expect "double-backtick inline code skipped" "0 candidate(s)" <<< 'Use ``echo `date` — output`` here.'
# One probe per rule not covered above, so a broken regex fails here.
expect "§8"   "§8"   <<< "The cache serves as a buffer."
expect "§20"  "§20"  <<< "Let me know if you need more."
expect "§23"  "§23"  <<< "We retry in order to avoid drops."
expect "§25"  "§25"  <<< "โดยสรุปแล้วระบบทำงานได้"
expect "§27"  "§27"  <<< "At its core, this is a queue."
expect "§59 English" "§59" <<< "As you know, the job runs nightly."
expect "§61"  "§61"  <<< "Some might argue this is slow."
expect "§62"  "§62"  <<< "The hard part is the consumer offsets."
expect "§62 Thai" "§62" <<< "ส่วนที่ยากคือการย้าย offset"
expect "§63"  "§63"  <<< "CI now takes 6 minutes. Overall, the migration was a win."
expect "§62/§63 controls" "0 candidate(s)" <<< "Overall latency fell 20%. Retry the failed part of a multipart upload."
expect "§7 Thai" "§7 Thai AI vocabulary" <<< "ทีมขอเน้นย้ำเรื่องนี้"
expect "§7 utilize" "§7 AI vocabulary: utilize" <<< "We utilize the cache."
expect "§7 utilization is a metric" "0 candidate(s)" <<< "CPU utilization hit 80%."
expect "§66"  "§66"  <<< "The auth service is the substrate for every client."
expect "§66 north star" "§66" <<< "Latency is our north star."
expect "§66 literal terms" "0 candidate(s)" <<< "Add a test harness and check the attack surface of the vector index."
expect "§7 landscape" "§7 AI vocabulary (abstract sense?)" <<< "The cloud landscape changed."
expect "§33"  "§33"  <<< "นอกจากนี้ยังแก้บั๊กด้วย"
expect "§36"  "§36"  <<< "เรามุ่งมั่นพัฒนาระบบ"
expect "§32.8" "§32.8" <<< "ขอบคุณท่านลูกค้าทุกท่าน"
expect "§51"  "§51"  <<< "ในยุคปัจจุบันทุกคนใช้แอป"
expect "§19"  "§19 curly quote" <<< "He said “ship it”."
expect "§53 numeral before English"  "§53 Thai numeral before an English noun" <<< "ระบบมีสอง skill ให้ใช้"
expect "§53 numeral after another word" "§53 Thai numeral before an English noun" <<< "เคสของอีกสี่ skill รันซ้ำ"
expect "§53 Arabic numeral is fine" "0 candidate(s)" <<< "ระบบมี 2 skill ให้ใช้ และ skill อีก 4 ตัว"
expect "§53 classifier VM ใบ"        "§53 classifier ใบ on a tech noun: VM ใหม่ 3 ใบ" <<< "ต้องสร้าง VM ใหม่ 3 ใบให้ worker"
expect "§53 classifier server ใบ"    "§53 classifier ใบ on a tech noun: server 2 ใบ" <<< "เพิ่ม server 2 ใบ"
expect "§53 classifier pods ใบ"      "§53 classifier ใบ on a tech noun: pods อีก 4 ใบ" <<< "scale pods อีก 4 ใบ"
expect "§53 classifier controls" "0 candidate(s)" <<'MD'
ลูกค้าแนบบัตร 2 ใบ
แนบใบเสร็จ 3 ใบ
ต้องสร้าง VM ใหม่ 3 เครื่อง
ออก invoice 2 ใบ
MD
# Three cues beyond single-line regexes: a word repeated next to itself (§53), many headings in a short text (§29),
# and a quantity in Thai number words (§56).
expect "PR draft: repeated word"      "§53 repeated word: จะทิ้ง row ทิ้ง" <<< "$(fixture humanize-th-pr-draft-planted)"
expect "PR draft: heading density"    "§29 many headings for a short text" <<< "$(fixture humanize-th-pr-draft-planted)"
expect "PR final: no hits"            "0 candidate(s)" <<< "$(fixture humanize-th-pr-final)"
expect "§53 English the the"          "§53 repeated word: the the" <<< "Run the the migration first."
expect "§53 Thai adjacent repeat"     "§53 repeated word: ระบบจะลบ ลบ" <<< "ระบบจะลบ ลบ file เก่า"
expect "repeated-word controls" "0 candidate(s)" <<'MD'
Use the `x` the same way.
deploy แล้ว `make` แล้วค่อย merge
ใช้ได้ทั้ง built-in ทั้ง plugin
ยิ่ง cache ยิ่งเร็ว
อ่านทีละ row ทีละ row
deploy เสร็จแล้ว merge แล้ว
อ่านได้ เขียนได้
เลือก A และ B และ C
Walk through it step by step, end to end.
I know that that works, and it had had a fix.
It is fast. Fast enough.
ผ่าน 35/35 35/35 รอบ
ค่อยๆ ทำ ช้า ๆ ไม่ต้องเร็วๆ
ทั้งช้าทั้งเปลือง
| ไม่รองรับ | รองรับ |
ไม่ผ่าน → ผ่าน
ไม่สำเร็จ หรือ สำเร็จ
รันเสร็จเลย deploy เลย
แก้ตัวนี้ branch นี้
MD
expect "§29 three short headings"     "§29 many headings for a short text" <<'MD'
## One
Short.
## Two
Short.
## Three
Short.
MD
expect "§29 two short headings ok"    "0 candidate(s)" <<'MD'
## One
Short.
## Two
Short.
MD
expect "§56 สามข้อ"                    "§56 quantity in Thai number words: สามข้อ" <<< "PR มีสามข้อยาวเท่ากัน"
expect "§56 ทั้งสี่แหล่ง"               "§56 quantity in Thai number words: ทั้งสี่" <<< "เทียบกับทั้งสี่แหล่งนี้แล้ว"
expect "§56 หกคำ"                      "§56 quantity in Thai number words: หกคำ" <<< "ซ้ำกันตั้งแต่หกคำขึ้นไป"
expect "§56 ทั้งสาม"                    "§56 quantity in Thai number words: ทั้งสาม" <<< "ขอบคุณผู้เขียนทั้งสามที่ช่วย"
expect "§56 duration สี่สัปดาห์"         "§56 quantity in Thai number words: สี่สัปดาห์" <<< "เปิด bot ไปสี่สัปดาห์"
expect "§56 duration สองวัน"            "§56 quantity in Thai number words: สองวัน" <<< "canary รันมาสองวัน"
expect "§56 สองอัน"                     "§56 quantity in Thai number words: สองอัน" <<< "มีสองอันที่เป็น bug จริง"
expect "§56 durations and อัน as numerals ok" "0 candidate(s)" <<< "เปิดไป 4 สัปดาห์ canary รันมา 2 วัน มี 2 อันที่เป็น bug จริง"
expect "§56 สี่ชื่อ"                     "§56 quantity in Thai number words: สี่ชื่อ" <<< "ใน list มีสี่ชื่อ"
expect "§56 สามไฟล์"                    "§56 quantity in Thai number words: สามไฟล์" <<< "PR นี้แก้สามไฟล์"
expect "§56 สองบรรทัด"                  "§56 quantity in Thai number words: สองบรรทัด" <<< "แก้สองบรรทัดพอ"
expect "§56 สองชั่วโมง"                  "§56 quantity in Thai number words: สองชั่วโมง" <<< "รอสองชั่วโมง"
expect "§56 dev nouns"                  "4 candidate(s)" <<< "เปิดสามหน้า แบ่งสองทีม ทำห้างาน ส่งสี่รูป"
expect "number before an English noun"  "§53 Thai numeral before an English noun" <<< "วันนี้เปิดห้า PR"
expect "§56 dev nouns as numerals ok"   "0 candidate(s)" <<< "ทั้ง 4 ชื่อ แก้ 3 ไฟล์ เปิด 3 หน้า แบ่ง 2 ทีม ทำ 5 งาน ส่ง 4 รูป"
expect "§56 compounds and idioms"       "0 candidate(s)" <<< "สามีนั่งเก้าอี้ หนึ่งในทีม รอบที่สองผ่าน ครั้งแรกพัง ห้ามงาน \`สี่ชื่อ\`"
expect "§56 README original lines"    "3 candidate(s)" <<'MD'
คำอธิบาย PR ที่มีสามข้อยาวเท่ากันเป๊ะ
เทียบกับทั้งสี่แหล่งนี้แล้ว ไม่เจอช่วงที่ซ้ำกันตั้งแต่หกคำขึ้นไป
MD
expect "§56 controls" "0 candidate(s)" <<'MD'
คำอธิบาย PR ที่มี 3 ข้อยาวเท่ากันเป๊ะ
เทียบกับทั้ง 4 แหล่งนี้แล้ว ไม่เจอช่วงที่ซ้ำกันตั้งแต่ 6 คำขึ้นไป
ขอบคุณผู้เขียนทั้ง 3 คนที่เผยแพร่งานภายใต้ MIT
skill จะอยู่ใน plugin ได้ต้องผ่านเกณฑ์
ครั้งแรกผ่าน รอบที่ห้าพัง ข้อที่สองยังค้าง
หนึ่งในนั้นคือ cache และตัวหนึ่งยังช้า
ใช้เวลาสองสามวัน แก้ทั้งสองฝั่ง
ระบบสามารถห้ามเก้าอี้ได้ `สามข้อ`
ทั้งสามารถอ่านได้ และทั้งห้ามเขียน
MD
expect "§56 ทั้งสาม then a space"         "§56 quantity in Thai number words: ทั้งสาม" <<< "ทั้งสาม คนช่วยกัน"
expect "§56 ทั้ง + Thai word, not a count" "0 candidate(s)" <<'MD'
ทั้งสามีและภรรยามาด้วย
ทั้งห้างและตลาดปิด
ทั้งสามัญชนและขุนนาง
ทั้งสามัคคีและอดทน
ทั้งสามเณรและพระ
ทั้งสี่แยกปิด
ทั้งสามารถอ่านได้ ทั้งห้ามเขียน ทั้งสี่เหลี่ยม ทั้งหกล้ม ทั้งเก้าอี้ ทั้งสองฝั่ง
MD
# ทั้ง + number fires before any Thai word except the few that make another word (the list just above).
for s in ทั้งสามอย่าง ทั้งสามแห่ง ทั้งสามฝ่ายตกลง ทั้งห้าหมวดหมู่ ทั้งสี่เป็น ทั้งห้าได้รับ "ทั้งสามจะ merge" ทั้งสามก็ผ่าน \
         ทั้งสามต้องแก้ ทั้งสามของเรา ทั้งสามงาน ทั้งห้ามีปัญหา ทั้งสามนี้ผ่าน ขอบคุณทั้งสาม "ทั้งสาม (A, B, C)"; do
  expect "§56 $s" "§56 quantity in Thai number words: ทั้ง" <<< "$s"
done
for s in สองอย่าง สามแห่ง สี่ด้าน สองฝ่าย ห้าหมวด สามสาขา สองประเทศ สามกรณี; do
  expect "§56 $s" "§56 quantity in Thai number words: $s" <<< "มี${s}ที่ต้องดู"
done
# An adjacent repeat is a typo even when the first word is a compound ending in the second.
expect "§53 นอกจาก จาก"   "§53 repeated word: นอกจาก จาก"   <<< "นอกจาก จาก B แล้ว"
expect "§53 ตั้งค่า ค่า"    "§53 repeated word: ตั้งค่า ค่า"    <<< "ตั้งค่า ค่า default"
expect "§53 ส่งงาน งาน"    "§53 repeated word: ส่งงาน งาน"    <<< "ส่งงาน งาน ให้ทีม"
expect "§53 ระบบลบ ลบ"    "§53 repeated word: ระบบลบ ลบ"    <<< "ระบบลบ ลบ file เก่า"
expect "repeated-word compounds" "0 candidate(s)" <<'MD'
นอกจาก A จาก B
ตั้งแต่ v2 แต่ v1
ตั้งค่า env ค่า default
ตรวจสอบสถานะ job สถานะ failed
ใช้ได้ถ้า config ถ้า
ไม่ได้เปิด flag เปิด
MD
# A "---" first line with no closing "---" is not frontmatter: the text below it is scanned.
expect "unclosed frontmatter scanned"   "L3: §7 AI vocabulary: delve" <<'MD'
---
title: x
We delve in.
MD
# scan.py imports as a module (no output on import) and scan() returns (line, section, label, match) tuples.
if out=$(python3 -B -c 'import sys; sys.path.insert(0, sys.argv[1]); import scan; assert scan.scan("We delve.") == [(1, "§7", "AI vocabulary", "delve")]' "$root/skills/humanize/scripts") && [[ -z "$out" ]]; then
  echo "PASS import as a module"; else echo "FAIL import as a module: $out"; fail=1; fi
# The new cues stay quiet on the repo's own writing: whole files, and each de-quoted example block.
corpus=("$root"/skills/humanize/examples.md "$root"/skills/humanize/playbooks/*.md "$root"/skills/*/SKILL.md "$root"/README.md "$root"/README.en.md)
out=$(python3 - "$scan" "${corpus[@]}" <<'PY'
import re, subprocess, sys
scan, files = sys.argv[1], sys.argv[2:]
labels = ("repeated word", "many headings", "Thai number words", "dummy-subject", "metaphor noun", "condition after the main clause", "classifier")
for f in files:
    text = open(f, encoding="utf-8").read()
    blocks, cur = [text], []
    for line in text.splitlines() + [""]:
        if line.startswith(">"):
            if "❌" not in line: cur.append(re.sub(r"^> ?", "", line))  # a ❌ line shows the tell on purpose
        elif cur: blocks.append("\n".join(cur)); cur = []
    for b in blocks:
        res = subprocess.run([sys.executable, scan, "-"], input=b.encode(), capture_output=True).stdout.decode()
        for hit in res.splitlines():
            if any(l in hit for l in labels): print(f"{f}: {hit}")
PY
)
if [[ -z "$out" ]]; then echo "PASS new cues quiet on examples, playbooks, SKILL and README files"; else echo "FAIL new cues fired:"; echo "$out"; fail=1; fi
# An unreadable file is a one-line error with its own exit code, not a traceback.
rc=0; out=$(python3 "$scan" "$root/no-such-file.md" 2>&1) || rc=$?
if [[ $rc -eq 2 && "$out" == "scan: cannot read "* && "$out" != *Traceback* ]]; then echo "PASS missing file exits 2"; else echo "FAIL missing file: exit $rc $out"; fail=1; fi
# The repo's own READMEs must scan clean: they are Thai prose this tool is meant to check.
for f in README.md README.en.md; do
  out=$(python3 "$scan" "$root/$f")
  if [[ "${out##*$'\n'}" == "0 candidate(s)"* ]]; then echo "PASS $f scans clean"; else echo "FAIL $f:"; echo "$out"; fail=1; fi
done
exit "$fail"
