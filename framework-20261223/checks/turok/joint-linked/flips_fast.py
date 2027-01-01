"""Flip test, early-stopping form of flips.py: for each judgment, flip one bit at a time of the reads it uses (in case order) and
stop at the first flip that changes its verdict.  Judgments not broken within CAP flips are listed with the number tried."""
import re, os, sys
src = open('run_obl.py').read().split('t=open(sys.argv[1])')[0]
ns = {}; exec(src, ns); run = ns['run']
t = open(sys.argv[1]).read(); CAP = int(sys.argv[2]) if len(sys.argv) > 2 else 3000
FIRST = sys.argv[3].split(',') if len(sys.argv) > 3 else []   # reads to try first
ONLY = sys.argv[4] if len(sys.argv) > 4 else None          # test only judgments containing this text
base = run(t); n = len(base)
m = re.search(r'^model (\w+) \{ case \[(.*)\] \}', t, re.M); model = m[1]; k = len(m[2].split(','))
reads = [r for r in re.findall(r'^read (\w+)', t, re.M) if r != 'one']
broken = []; unbroken = []
for j in range(n):
    text = base[j][1]
    if ONLY and ONLY not in text: continue
    used = [r for r in reads if re.search(r'\b' + r + r'\b', text)]
    used = [r for r in FIRST if r in used] + [r for r in used if r not in FIRST]
    tried = 0; hit = None
    for r in used:
        for i in range(k):
            tried += 1
            if run(t, flip=(model, r, i))[j][3] != base[j][3]: hit = (r, i); break
            if tried >= CAP: break
        if hit or tried >= CAP: break
    (broken if hit else unbroken).append((text, hit, tried))
print('judgments tested:', len(broken) + len(unbroken), 'of', n, 'broken by some single flip:', len(broken), 'not broken:', len(unbroken))
for text, hit, tried in broken: print('  broken by', hit, ':', text[:110])
for text, hit, tried in unbroken: print('  not broken in', tried, 'flips:', text[:110])
