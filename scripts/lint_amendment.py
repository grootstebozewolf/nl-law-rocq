#!/usr/bin/env python3
"""Lint a proposed amendment against official BWB XML.

usage: lint_amendment.py XML ARTIKEL LID ANCHOR [ONDERDEEL]
  ARTIKEL  article number as printed, e.g. 2.10 or 20a
  LID      lid number, or - if the provision is cited without a lid
  ANCHOR   words after which text is inserted (or that are replaced)
  ONDERDEEL optional path of a cited onderdeel inside that lid, its list
           numbers joined by '/', e.g. a or a/2 (for "onderdeel a, onder 2°");
           prefixed with '!' (e.g. !d) it names an onderdeel the amendment
           inserts, which must NOT exist yet (new and free)

Checks, and exits non-zero if any fails:
  * the article exists (exactly one current <artikel> with that <nr>);
  * if LID is a number: that lid exists; if LID is -: the article has no
    numbered leden (so citing it without a lid is unambiguous);
  * ANCHOR occurs verbatim (whitespace-normalised) exactly once in it;
  * if ONDERDEEL is given: that nested onderdeel exists in the lid (or in
    the article, for LID -), e.g. a/2 needs an item "a." whose own list has
    an item "2°."; for !PATH: that onderdeel does not exist (new and free);
then prints where the anchor sits (body text or table header) and, if the
provision holds a table, its rows, so that cross-references such as
"kolom I" or "de voorgaande regel" can be checked against them.
Only the standard library is used.
"""
import re, sys
import xml.etree.ElementTree as ET

def norm(s): return re.sub(r'\s+', ' ', s).strip()
def text(e): return norm(''.join(e.itertext()))

def item_nr(li):
    """'a.' -> 'a', '2°.' -> '2', '1°' -> '1'."""
    nr = li.find('li.nr')
    return norm(nr.text or '').rstrip('.').rstrip('°') if nr is not None else None

def find_onderdeel(scope, steps):
    """The <li> reached by following list numbers [steps] from [scope]
    (first list level, then the list inside that item, ...), or None."""
    cur = scope
    for st in steps:
        hit = None
        for lijst in cur.findall('lijst'):
            for li in lijst.findall('li'):
                if item_nr(li) == st: hit = li; break
            if hit is not None: break
        if hit is None: return None
        cur = hit
    return cur

def main():
    xml, art, lid, anchor = sys.argv[1:5]
    path = sys.argv[5] if len(sys.argv) > 5 and sys.argv[5] not in ('', '-') else None
    anchor = norm(anchor)
    root = ET.parse(xml).getroot()
    arts = [a for a in root.iter('artikel')
            if a.find('kop/nr') is not None and norm(a.find('kop/nr').text or '') == art]
    ok = True
    print(f'{xml}: artikel {art}, lid {lid}')
    if len(arts) != 1:
        print(f'  FAIL: {len(arts)} articles numbered {art}'); return 1
    a = arts[0]
    leden = [l for l in a.findall('lid') if l.find('lidnr') is not None]
    if lid == '-':
        if leden:
            print(f'  FAIL: article has {len(leden)} numbered leden; cite one'); ok = False
        scope = a
    else:
        hits = [l for l in leden if norm(l.find('lidnr').text or '') == lid]
        if len(hits) != 1:
            print(f'  FAIL: lid {lid} not found (leden: {[norm(l.find("lidnr").text) for l in leden]})')
            return 1
        scope = hits[0]
    n = text(scope).count(anchor)
    print(f'  anchor occurrences in scope: {n}')
    if n != 1: ok = False; print('  FAIL: anchor must occur exactly once')
    if path and path.startswith('!'):
        if find_onderdeel(scope, path[1:].split('/')) is not None:
            print(f'  FAIL: onderdeel {path[1:]} already exists (not free)'); ok = False
        else:
            print(f'  onderdeel {path[1:]} is new and free')
    elif path:
        if find_onderdeel(scope, path.split('/')) is None:
            print(f'  FAIL: onderdeel {path} not found'); ok = False
        else:
            print(f'  onderdeel {path} exists')
    for al in scope.iter('al'):
        if anchor in text(al):
            inhead = any(al in list(th.iter('al')) for th in scope.iter('thead'))
            print('  anchor sits in:', 'table header (thead) cell' if inhead else 'body text (al)')
    for tb in scope.iter('tbody'):
        rows = [[text(e) for e in r.findall('entry')] for r in tb.findall('row')]
        print(f'  table rows: {len(rows)}')
        for i, r in enumerate(rows, 1): print(f'    regel {i}: {r}')
    print('  OK' if ok else '  FAILED')
    return 0 if ok else 1

if __name__ == '__main__':
    sys.exit(main())
