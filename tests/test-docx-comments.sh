#!/usr/bin/env bash
# skills/action-items/scripts/docx_comments.py keeps what Word stores outside comments.xml: which comment answers
# which, and which thread is resolved. Also: breaks, tabs and hyphens inside a comment, attached text over two
# paragraphs or in a text box, an emoji, tracked deletions, a comment on a footnote, renamed or default-typed parts, a listed part
# that is missing, a file without comments, and files it must refuse.
# Run from anywhere: bash tests/test-docx-comments.sh
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
python3 - "$root/skills/action-items/scripts/docx_comments.py" "$tmp" <<'PY'
import subprocess, sys, zipfile
script, tmp = sys.argv[1:]
NS = 'xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main" xmlns:w14="http://schemas.microsoft.com/office/word/2010/wordml" xmlns:w15="http://schemas.microsoft.com/office/word/2012/wordml"'
def c(i, who, *paras):
    ps = ''.join(f'<w:p w14:paraId="{i}{n}"><w:r><w:t>{t}</w:t></w:r></w:p>' for n, t in enumerate(paras))
    return f'<w:comment w:id="{i}" w:author="{who}" w:date="2026-12-22T10:00:00Z">{ps}</w:comment>'
BODY = '<w:p><w:commentRangeStart w:id="0"/><w:r><w:t>the budget</w:t></w:r><w:commentRangeEnd w:id="0"/><w:r><w:t> is final</w:t></w:r></w:p>'
def docx(name, comments=None, ext=None, ns=NS, body=BODY, notes=None, n='', default=None, ghost=''):
    parts = {f'document{n}': ('document.main', f'<w:document {ns}><w:body>{body}</w:body></w:document>')}
    if comments: parts[f'comments{n}'] = ('comments', f'<w:comments {ns}>{comments}</w:comments>')
    if ext: parts['commentsExtended'] = ('commentsExtended', f'<w15:commentsEx {ns}>{ext}</w15:commentsEx>')
    if notes: parts['footnotes'] = ('footnotes', f'<w:footnotes {ns}>{notes}</w:footnotes>')
    with zipfile.ZipFile(f'{tmp}/{name}', 'w', zipfile.ZIP_DEFLATED) as z:
        z.writestr('[Content_Types].xml', '<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">' + ''.join(
            f'<Override PartName="/word/{p}.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.{t}+xml"/>' for p, (t, _) in parts.items() if p != default) + ghost + (
            f'<Default Extension="xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.{parts[default][0]}+xml"/>' if default else '') + '</Types>')
        for p, (_, x) in parts.items(): z.writestr(f'word/{p}.xml', x)
def run(name):
    r = subprocess.run([sys.executable, script, f'{tmp}/{name}'], capture_output=True, text=True)
    return r.returncode, r.stdout
three = c(0, 'Dao', 'Check this', 'by Friday') + c(1, 'Nok', 'Done soon') + c(2, 'Dao', 'Order badges')
# the link uses the id of the LAST paragraph of a comment: 01, not 00
docx('threads.docx', three, '<w15:commentEx w15:paraId="01" w15:done="0"/><w15:commentEx w15:paraId="10" w15:paraIdParent="01" w15:done="0"/><w15:commentEx w15:paraId="20" w15:done="1"/>')
docx('old.docx', three)
docx('strict.docx', c(0, 'Dao', 'Hi'), ns=NS.replace('http://schemas.openxmlformats.org/wordprocessingml/2006/main', 'http://purl.oclc.org/ooxml/wordprocessingml/main'))
docx('none.docx'); open(f'{tmp}/bad.docx', 'w').write('x')
T = '<w:r><w:t>%s</w:t></w:r>'
START, END = '<w:commentRangeStart w:id="0"/>', '<w:commentRangeEnd w:id="0"/>'
hi = c(0, 'Dao', 'Hi')
docx('breaks.docx', c(0, 'Dao', 'Nok: 2027</w:t><w:noBreakHyphen/><w:t>01</w:t><w:br/><w:t>Ploy:</w:t><w:tab/><w:t>9 Jan'))
docx('twopara.docx', hi, body=f'<w:p>{START}{T % 100}</w:p><w:p>{T % 250}{END}</w:p>')
docx('textbox.docx', hi, body=f'<w:p>{START}<x:AlternateContent xmlns:x="x"><x:Choice>{T % "Box"}</x:Choice><x:Fallback>{T % "Box"}</x:Fallback></x:AlternateContent>{END}</w:p>')
EMOJI = '<x:AlternateContent xmlns:x="x"><x:Choice><x:symEx x:char="1F44D"/></x:Choice><x:Fallback><w:t>👍</w:t></x:Fallback></x:AlternateContent>'
docx('emoji.docx', c(0, 'Dao', f'</w:t>{EMOJI}<w:t>'), body=f'<w:p>{START}{T % "plan "}<w:r>{EMOJI}</w:r>{END}</w:p>')  # how Word stores an emoji
deep = '<w:t>deep</w:t>'
for _ in range(40):
    deep = f'<x:AlternateContent xmlns:x="x"><x:Choice><w:t> </w:t></x:Choice><x:Fallback>{deep}</x:Fallback></x:AlternateContent>'
TAB = '<x:AlternateContent xmlns:x="x"><x:Choice><w:tab/></x:Choice><x:Fallback><w:tab/></x:Fallback></x:AlternateContent>'
docx('copies.docx', hi, body=f'<w:p>{START}{T % "a"}<w:r>{TAB}</w:r>{T % "b "}<w:r>{deep}</w:r>{END}</w:p>')  # no text in either copy; 40 levels must not take 2**40 steps
docx('footnote.docx', hi, body='<w:p/>', notes=f'<w:footnote><w:p>{START}{T % "a note"}{END}</w:p></w:footnote>')
docx('renamed.docx', hi, n='2')
docx('default1.docx', hi, default='document'); docx('default2.docx', hi, default='comments')  # .NET writes the first part this way
docx('ghost.docx', hi, ghost='<Override PartName="/word/footnotes.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.footnotes+xml"/>')
docx('tracked.docx', c(0, 'Dao', 'by </w:t></w:r><w:del><w:r><w:delText>5</w:delText><w:noBreakHyphen/></w:r></w:del><w:r><w:t>10 Jan'),
     body=f'<w:p>{START}{T % "kept"}<w:del><w:r><w:noBreakHyphen/></w:r>{END}</w:del>{T % "after"}</w:p>')
with zipfile.ZipFile(f'{tmp}/sheet.xlsx', 'w') as z:
    z.writestr('[Content_Types].xml', '<Types><Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/></Types>')
    z.writestr('xl/workbook.xml', '<x/>')
with zipfile.ZipFile(f'{tmp}/encoding.docx', 'w') as z: z.writestr('[Content_Types].xml', '<?xml version="1.0" encoding="bogus"?><Types/>')
raw = bytearray(open(f'{tmp}/threads.docx', 'rb').read()); at = raw.index(b'word/comments.xml') + 40
raw[at:at + 12] = bytes(b ^ 255 for b in raw[at:at + 12]); open(f'{tmp}/damaged.docx', 'wb').write(raw)
want = {
 'threads.docx': (0, '[open] Dao, 2026-12-22, on "the budget": Check this / by Friday\n  reply, Nok, 2026-12-22: Done soon\n[resolved] Dao, 2026-12-22: Order badges\n'),
 'old.docx': (0, '[open] Dao, 2026-12-22, on "the budget": Check this / by Friday\n[open] Nok, 2026-12-22: Done soon\n[open] Dao, 2026-12-22: Order badges\n'),
 'strict.docx': (0, '[open] Dao, 2026-12-22, on "the budget": Hi\n'),
 'breaks.docx': (0, '[open] Dao, 2026-12-22, on "the budget": Nok: 2027-01 / Ploy: 9 Jan\n'),
 'twopara.docx': (0, '[open] Dao, 2026-12-22, on "100 / 250": Hi\n'),
 'textbox.docx': (0, '[open] Dao, 2026-12-22, on "Box": Hi\n'),
 'emoji.docx': (0, '[open] Dao, 2026-12-22, on "plan 👍": 👍\n'),
 'copies.docx': (0, '[open] Dao, 2026-12-22, on "a b deep": Hi\n'),
 'footnote.docx': (0, '[open] Dao, 2026-12-22, on "a note": Hi\n'),
 'renamed.docx': (0, '[open] Dao, 2026-12-22, on "the budget": Hi\n'),
 'default1.docx': (0, '[open] Dao, 2026-12-22, on "the budget": Hi\n'),
 'default2.docx': (0, '[open] Dao, 2026-12-22, on "the budget": Hi\n'),
 'ghost.docx': (0, '[open] Dao, 2026-12-22, on "the budget": Hi\n'),
 'tracked.docx': (0, '[open] Dao, 2026-12-22, on "kept": by 10 Jan\n'),
 'none.docx': (0, 'no comments\n'), 'bad.docx': (2, ''), 'sheet.xlsx': (2, ''), 'damaged.docx': (2, ''), 'encoding.docx': (2, '')}
fail = 0
for name, w in want.items():
    got = run(name); ok = got == w; fail |= not ok
    print('PASS' if ok else 'FAIL', name, '' if ok else got)
sys.exit(fail)
PY
