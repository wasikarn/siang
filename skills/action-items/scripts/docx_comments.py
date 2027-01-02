#!/usr/bin/env python3
"""docx_comments.py <file.docx>: print the comments of a Word file by thread.

One block per thread: [open] or [resolved], author, date, the text it is attached to, the comment, then its replies.
Word keeps replies and the resolved mark in word/commentsExtended.xml, linked by the id of a comment's last paragraph.
Exit 0 (also when there are no comments), 2 when it is not a Word file or cannot be read, 64 on wrong usage."""
import re
import sys
import xml.etree.ElementTree as ET
import zipfile
import zlib


def name(key):  # transitional and strict files use different namespaces, so compare local names only
    return key.rsplit('}', 1)[-1]


def attr(el, key):
    return next((v for k, v in el.attrib.items() if name(k) == key), None)


def walk(el):  # skip deleted and moved-away text, but never the end of a comment's range
    yield el
    use = None
    if name(el.tag) == 'AlternateContent':  # one content stored twice: a text box has its text in both copies, an emoji only in Fallback
        use = next((c for c in el if any(name(e.tag) == 't' and (e.text or '').strip() for e in c.iter())), next(iter(el), None))
    for child in el:
        if name(child.tag) in ('del', 'moveFrom') or name(el.tag) == 'AlternateContent' and child is not use:
            yield from (e for e in child.iter() if name(e.tag).startswith('commentRange'))
        else:
            yield from walk(child)


def piece(el):
    tag = name(el.tag)
    if tag == 't':
        return el.text or ''
    return {'noBreakHyphen': '-', 'p': '\n', 'br': '\n', 'cr': '\n', 'tab': ' ', 'ptab': ' ', 'sym': ' '}.get(tag, '')


def lines(s):  # one output line per comment: ' / ' marks where a line or paragraph ended
    return ' / '.join(' '.join(x.split()) for x in s.split('\n') if x.strip())


def threads(path):
    with zipfile.ZipFile(path) as z:  # part names differ between writers (document2.xml), so find a part by its content type
        override, default = {}, {}
        for o in ET.fromstring(z.read('[Content_Types].xml')):
            kind = attr(o, 'ContentType') or ''
            if attr(o, 'PartName'):
                override[attr(o, 'PartName').lstrip('/').lower()] = kind
            else:
                default[(attr(o, 'Extension') or '').lower()] = kind

        def part(pattern):
            for n in z.namelist():
                low = n.lower()
                if low != '[content_types].xml' and '/glossary/' not in low and re.search(pattern, override.get(low, default.get(low.rsplit('.', 1)[-1], ''))):
                    return ET.fromstring(z.read(n))
        main = part(r'word.*\.main\+xml$')
        if main is None:
            raise ValueError('not a Word file')
        bodies = [main, part(r'\.footnotes\+xml$'), part(r'\.endnotes\+xml$')]
        found, extended = part(r'wordprocessingml\.comments\+xml$'), part(r'\.commentsExtended\+xml$')
    comments, by_para, anchors, active = {}, {}, {}, set()
    for c in found if found is not None else ():
        cid = attr(c, 'id')
        comments[cid] = dict(author=attr(c, 'author') or 'unknown', date=(attr(c, 'date') or 'no date')[:10],
                             text=lines(''.join(map(piece, walk(c)))) or '(no text)', parent=None, done=False, replies=[])
        for p in c.iter():
            if name(p.tag) == 'p' and attr(p, 'paraId'):
                by_para[attr(p, 'paraId')] = cid
    for e in extended if extended is not None else ():
        cid = by_para.get(attr(e, 'paraId'))
        if cid:
            comments[cid]['done'] = attr(e, 'done') in ('1', 'true', 'on')
            comments[cid]['parent'] = by_para.get(attr(e, 'paraIdParent'))
    for el in (el for body in bodies if body is not None for el in walk(body)):
        tag = name(el.tag)
        if tag == 'commentRangeStart':
            active.add(attr(el, 'id'))
        elif tag == 'commentRangeEnd':
            active.discard(attr(el, 'id'))
        else:
            for cid in active:
                anchors[cid] = anchors.get(cid, '') + piece(el)
    for cid, c in comments.items():
        c['on'] = lines(anchors.get(cid, ''))
        if c['parent'] in comments and c['parent'] != cid:
            comments[c['parent']]['replies'].append(c)
        else:
            c['parent'] = None
    return [c for c in comments.values() if c['parent'] is None]


def show(c, depth=0):
    if depth:
        print(f"{'  ' * depth}reply, {c['author']}, {c['date']}: {c['text']}")
    else:
        on = c['on'] if len(c['on']) <= 160 else c['on'][:160] + '...'
        print(f"[{'resolved' if c['done'] else 'open'}] {c['author']}, {c['date']}" + (f', on "{on}"' if on else '') + f": {c['text']}")
    for r in c['replies']:
        show(r, depth + 1)


if __name__ == '__main__':
    if len(sys.argv) != 2:
        print(__doc__, file=sys.stderr)
        sys.exit(64)
    try:
        found = threads(sys.argv[1])
    except (OSError, zipfile.BadZipFile, zlib.error, ET.ParseError, LookupError, ValueError, EOFError, RuntimeError) as e:
        print(f'docx_comments: cannot read {sys.argv[1]}: {e}', file=sys.stderr)
        sys.exit(2)
    for c in found:
        show(c)
    if not found:
        print('no comments')
