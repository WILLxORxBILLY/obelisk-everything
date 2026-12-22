# REVIEW PROBE (tracker #92, starscream): run only from a COPY OUTSIDE the record, never inside this run folder: it reads the committed logs and writes files that hold per-step sizes, which the protocol keeps out of the record; some probes expect the reviewer's original file names.
# tracker #92 review probe 4: do the reader's moved windows coincide with the format gate's moved windows? (no reader call)
import json, re, sys, os, collections
R = sys.argv[1]
steps = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'p2_steps.json')))
fg = {}; stand = None
for line in open(os.path.join(R, 'format_gate.md')):
    m = re.match(r'### (.+?): (const-[\w+-]+)\s*$', line)
    if m: stand = m.group(1).lower() + ':' + m.group(2); continue
    m = re.match(r'\| (\d{4}-\d\d-\d\d) → (\d{4}-\d\d-\d\d) \|(.*)', line)
    if m and stand:
        cells = [c.strip() for c in m.group(3).split('|')]
        cls = [c.split()[-1] if c else None for c in cells[:3]]
        fg[(stand, m.group(1), m.group(2))] = cls
moved = [s for s in steps if s['avail'] and any(s['cls'])]
against = [s for s in moved if not all(c <= 0 for c in s['cls'])]
found = 0; tab = collections.Counter()
for s in moved:
    k = (s['stand'], s['dates'][0], s['dates'][1])
    c = fg.get(k)
    if c is None: continue
    found += 1
    for i, ax in enumerate(('D1', 'D2', 'D3')):
        if c[i] in ('+', '-', '−'): tab[(ax, 'against' if s in against else 'with')] += 1
print('reader-moved windows matched in format_gate.md:', found, 'of', len(moved))
print('of those, also moved on the style axis:', dict(tab))
allfg = collections.Counter()
for k, c in fg.items():
    for i, ax in enumerate(('D1', 'D2', 'D3')):
        if c[i] in ('+', '-', '−'): allfg[ax] += 1
print('style-moved window rows in the table (dups included):', dict(allfg), 'rows', len(fg))
