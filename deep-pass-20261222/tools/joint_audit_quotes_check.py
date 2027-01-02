"""Quote check for the joint audit (joint-audit-20270101/AUDIT.md and RELEASES.md). Own script, Python 3.
Run from deep-pass-20261222: python3 -I tools/joint_audit_quotes_check.py
Rule: every quoted stretch of 12 or more characters (text between paired double quotes on one line) must be an exact substring,
after folding quote characters, removing Markdown ** and collapsing spaces, of the claim of a record cited on the same line
(R<reader>-<n> or M-<n>, from backfill-20261231/readers/). Those records' own quotes are checked against their sources by
tools/backfill_quotes_check.py. Lines with a quote but no cited record fail."""
import json, glob, re, os
recs = {}
for f in glob.glob('backfill-20261231/readers/*.jsonl'):
    for l in open(f, encoding='utf8'):
        d = json.loads(l); recs[d['id']] = d['claim']
def norm(s):
    s = s.replace('\u201c', '"').replace('\u201d', '"').replace('\u2018', "'").replace('\u2019', "'").replace('**', '')
    return re.sub(r'\s+', ' ', s).strip()
ok = True; n = good = 0
for path in ['joint-audit-20270101/AUDIT.md', 'joint-audit-20270101/RELEASES.md']:
    for ln, line in enumerate(open(path, encoding='utf8'), 1):
        if line.count('"') < 2: continue
        ids = re.findall(r'\b(R\d+-\d+|M-\d+)\b', line)
        for q in line.split('"')[1::2]:
            if len(q.strip()) < 12: continue
            n += 1; qq = norm(q)
            hit = [i for i in ids if i in recs and any(qq in norm(part) for part in recs[i].split(' ... '))]
            if hit: good += 1
            else:
                ok = False; print('FAIL %s:%d "%s" cites %s' % (path, ln, q[:90], ', '.join(ids) or 'no record'))
print('quoted stretches of 12+ characters: %d; found in a record cited on the same line: %d' % (n, good))
print(('PASS' if ok else 'FAIL') + ' every quote in AUDIT.md and RELEASES.md is an exact part of a record cited beside it')
