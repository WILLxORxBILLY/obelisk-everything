"""Flip test for covers judgments: for a prove, flip the target read at case 0 (and then at later cases, up to CAP) and
report the first flip that breaks it; for a refute, count the colliding pairs on disjoint cases (two or more means no single
flip can undo it).  Each trial runs through run_obl.py's own evaluator on a reduced file.  Usage: flips_covers.py FILE [CAP]"""
import re, sys, collections
src = open('run_obl.py').read().split('t=open(sys.argv[1])')[0]
ns = {}; exec(src, ns); run = ns['run']
t = open(sys.argv[1]).read(); CAP = int(sys.argv[2]) if len(sys.argv) > 2 else 20; lines = t.splitlines()
mline = next(l for l in lines if l.startswith('model ')); model = re.match(r'model (\w+)', mline)[1]
reads = {re.match(r'read (\w+)', l)[1]: l for l in lines if l.startswith('read ')}
vals = {k: [int(x) for x in re.search(r'\[(.*)\]', l)[1].split(',')] for k, l in reads.items()}
for j in [l for l in lines if re.match(r'(prove|refute) covers', l)]:
    m = re.search(r'covers\(\[(.*)\],\s*(\w+)\)', j); ks = [x.strip() for x in m[1].split(',')]; tgt = m[2]
    red = '\n'.join([mline] + [reads[r] for r in reads if r == 'one' or r in ks + [tgt]] + [j]) + '\n'
    if j.startswith('prove'):
        base = run(red)[0][3]; hit = None
        for i in range(CAP):
            if run(red, flip=(model, tgt, i))[0][3] != base: hit = i; break
        print(('  broken by flipping %s at case %d: ' % (tgt, hit) if hit is not None else '  not broken in %d flips: ' % CAP) + j)
    else:
        g = collections.defaultdict(lambda: [[], []])
        for i in range(len(vals['one'])): g[tuple(vals[k][i] for k in ks)][vals[tgt][i]].append(i)
        pairs = sum(min(len(a), len(b)) for a, b in g.values())
        print('  %d colliding pairs on disjoint cases, so %s: %s' % (pairs, 'no single flip can undo it' if pairs >= 2 else 'one flip may undo it', j))
