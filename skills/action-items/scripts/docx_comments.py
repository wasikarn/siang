#!/usr/bin/env python3
"""docx_comments.py <file.docx>: print the comments of a Word file by thread.

One block per thread: [open] or [resolved], author, date, the text it is attached to, the comment, then its replies.
Word keeps replies and the resolved mark in word/commentsExtended.xml, linked by the id of a comment's last paragraph.
Exit 0 (also when there are no comments), 2 when the file cannot be read, 64 on wrong usage."""
import sys
import xml.etree.ElementTree as ET
import zipfile


def name(key):  # transitional and strict files use different namespaces, so compare local names only
    return key.rsplit('}', 1)[-1]


def attr(el, key):
    return next((v for k, v in el.attrib.items() if name(k) == key), None)


def text(el):
    paras = [''.join(t.text or '' for t in p.iter() if name(t.tag) == 't') for p in el.iter() if name(p.tag) == 'p']
    return ' '.join(' '.join(paras).split())


def threads(path):
    with zipfile.ZipFile(path) as z:
        parts = set(z.namelist())
        root = {p: ET.fromstring(z.read(f'word/{p}.xml')) if f'word/{p}.xml' in parts else ()
                for p in ('document', 'comments', 'commentsExtended')}
    comments, by_para, anchors, active = {}, {}, {}, set()
    for c in root['comments']:
        cid = attr(c, 'id')
        comments[cid] = dict(author=attr(c, 'author') or 'unknown', date=(attr(c, 'date') or 'no date')[:10],
                             text=text(c) or '(no text)', parent=None, done=False, replies=[])
        for p in c.iter():
            if name(p.tag) == 'p' and attr(p, 'paraId'):
                by_para[attr(p, 'paraId')] = cid
    for e in root['commentsExtended']:
        cid = by_para.get(attr(e, 'paraId'))
        if cid:
            comments[cid]['done'] = attr(e, 'done') in ('1', 'true', 'on')
            comments[cid]['parent'] = by_para.get(attr(e, 'paraIdParent'))
    for el in root['document'].iter() if len(root['document']) else ():
        tag = name(el.tag)
        if tag == 'commentRangeStart':
            active.add(attr(el, 'id'))
        elif tag == 'commentRangeEnd':
            active.discard(attr(el, 'id'))
        elif tag == 't':
            for cid in active:
                anchors[cid] = anchors.get(cid, '') + (el.text or '')
    for cid, c in comments.items():
        c['on'] = ' '.join(anchors.get(cid, '').split())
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
    except (OSError, zipfile.BadZipFile, ET.ParseError) as e:
        print(f'docx_comments: cannot read {sys.argv[1]}: {e}', file=sys.stderr)
        sys.exit(2)
    for c in found:
        show(c)
    if not found:
        print('no comments')
