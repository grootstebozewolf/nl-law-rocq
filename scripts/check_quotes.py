#!/usr/bin/env python3
"""Second-reading helper: check that the statute quotes of a cycle write-up
are verbatim in the official BWB XML.

usage: check_quotes.py XML WRITEUP.md

A quote is a Markdown blockquote that starts with "> **Art. N ...**"; it may
run over several "> " lines.  Its text (after an optional "(...)." source
note) is split at "[...]"; every fragment of ten characters or more must
occur verbatim (whitespace-normalised) in the plain text of article N, with
lid numbers and onderdeel markers ("1.", "a.", "2°.") ignored on both sides
(not after "onder", where "2°." is text).  Exits non-zero if a fragment is
missing.  Only the standard library is used.
"""
import re, sys
import xml.etree.ElementTree as ET

def plain(e):
    out = []
    def rec(e):
        if e.tag in ('meta-data', 'redactie', 'kop', 'lidnr', 'li.nr'):
            if e.tail: out.append(e.tail)
            return
        if e.text: out.append(e.text)
        for c in e: rec(c)
        if e.tail: out.append(e.tail)
    rec(e)
    return re.sub(r'\s+', ' ', ''.join(out))

def main():
    xmlf, docf = sys.argv[1:3]
    arts = {}
    for a in ET.parse(xmlf).getroot().iter('artikel'):
        k = a.find('kop')
        nr = (k.findtext('nr') or '').strip() if k is not None else ''
        if nr and nr not in arts: arts[nr] = plain(a)
    quotes, cur = [], None
    for line in open(docf, encoding='utf-8').read().split('\n'):
        if line.startswith('> **Art.'):
            if cur: quotes.append(cur)
            cur = line[2:]
        elif line.startswith('> ') and cur is not None:
            cur += ' ' + line[2:]
        else:
            if cur: quotes.append(cur)
            cur = None
    if cur: quotes.append(cur)
    tot = bad = 0
    for q in quotes:
        m = re.match(r'\*\*Art\. (\d+(?:\.\d+)*[a-z]*)[^*]*\*\*\s*(?:\([^)]*\)\.)?\s*(.*)', q)
        if not m: continue
        art, body = m.group(1), m.group(2)
        if art not in arts:
            print(f'  FAIL: artikel {art} not in {xmlf}'); bad += 1; continue
        body = re.sub(r'(?<!onder)(^|\s)(\d+|[a-z]|\d°)\. ', ' ', body)
        for frag in body.split('[...]'):
            frag = re.sub(r'\s+', ' ', frag).strip(' .;:')
            if len(frag) < 10: continue
            tot += 1
            if frag not in arts[art]:
                bad += 1; print(f'  NOT VERBATIM in artikel {art}: {frag[:150]}')
    print(f'{docf}: {tot} quoted fragments checked against {xmlf}, {bad} not verbatim')
    return 1 if bad or tot == 0 else 0

if __name__ == '__main__':
    sys.exit(main())
