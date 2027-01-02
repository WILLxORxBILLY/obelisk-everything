"""Flip test for Common_15_Kept.obl, one judgment per process: the judgment is evaluated by run_obl.py's own evaluator on a
reduced file (the model line, the reads the judgment uses, and the judgment).  Flip one bit at a time of those reads, in case
order, and stop at the first flip that changes the verdict, or at CAP flips.  For a refute, also report its witnesses: a
force refute made 'Both' by several cases on each side, or a covers refute with two collisions on disjoint cases, cannot be
undone by one flip.  Usage: python3 flips_kept.py FILE CAP [CAP_COVERS]; runs 4 judgments at a time."""
import re, sys
from concurrent.futures import ProcessPoolExecutor
src = open('run_obl.py').read().split('t=open(sys.argv[1])')[0]
ns = {}; exec(src, ns); run = ns['run']
t = open(sys.argv[1]).read(); CAP = int(sys.argv[2]); CAPC = int(sys.argv[3]) if len(sys.argv) > 3 else CAP
lines = t.splitlines()
mline = next(l for l in lines if l.startswith('model '))
model = re.match(r'model (\w+)', mline)[1]; k = len(re.search(r'case \[(.*)\]', mline)[1].split(','))
reads = {re.match(r'read (\w+)', l)[1]: l for l in lines if l.startswith('read ')}
judg = [l for l in lines if re.match(r'(prove|refute) ', l)]
def test(j):
    used = [r for r in reads if r != 'one' and re.search(r'\b' + r + r'\b', j)]
    red = '\n'.join([mline] + [reads[r] for r in reads if r == 'one' or r in used] + [j]) + '\n'
    base = run(red)[0][3]; cap = CAPC if 'covers' in j else CAP; tried = 0
    for r in used:
        for i in range(k):
            tried += 1
            if run(red, flip=(model, r, i))[0][3] != base: return j, (r, i), tried, base
            if tried >= cap: return j, None, tried, base
    return j, None, tried, base
with ProcessPoolExecutor(4) as ex: R = list(ex.map(test, judg))
print('judgments:', len(R), 'holding:', sum(b for *_, b in R), 'broken by one flip:', sum(1 for _, h, _, _ in R if h))
for j, h, n, b in R: print(('  broken by %s after %d flips: ' % (h, n) if h else '  not broken in %d flips: ' % n) + j)
