"""Exhaustive single-flip test for force judgments.  A force judgment's verdict depends only on how many cases carry each
combination (signature) of the values of the reads it uses.  Flipping read r at case i moves one case from its signature to
another, with the same effect for every case of that signature.  So trying one case of each signature, for each read the
judgment uses, tries every single flip.  Each trial is judged by run_obl.py's own evaluator on a reduced file (the model
line, the reads the judgment uses, the judgment).  Covers judgments are skipped (their verdict depends on which cases collide).
Usage: python3 flips_sig.py FILE"""
import re, sys
src = open('run_obl.py').read().split('t=open(sys.argv[1])')[0]
ns = {}; exec(src, ns); run = ns['run']
t = open(sys.argv[1]).read(); lines = t.splitlines()
mline = next(l for l in lines if l.startswith('model ')); model = re.match(r'model (\w+)', mline)[1]
reads = {re.match(r'read (\w+)', l)[1]: l for l in lines if l.startswith('read ')}
vals = {k: [int(x) for x in re.search(r'\[(.*)\]', l)[1].split(',')] for k, l in reads.items()}
out = []
for j in [l for l in lines if re.match(r'(prove|refute) ', l)]:
    if 'covers' in j: out.append('  skipped (covers): ' + j); continue
    used = [r for r in reads if r != 'one' and re.search(r'\b' + r + r'\b', j)]
    red = '\n'.join([mline] + [reads[r] for r in reads if r == 'one' or r in used] + [j]) + '\n'
    base = run(red)[0][3]; rep = {}
    for i in range(len(vals['one'])): rep.setdefault(tuple(vals[r][i] for r in used), i)
    hit = None; n = 0
    for sig, i in sorted(rep.items()):
        for r in used:
            n += 1
            if run(red, flip=(model, r, i))[0][3] != base: hit = (r, i, sig); break
        if hit: break
    out.append(('  broken by flipping %s at case %d (signature %s): ' % hit if hit else
                '  no single flip changes it (all %d signature-read trials): ' % n) + j)
print('judgments:', len(out), '; broken by one flip:', sum('broken' in o for o in out))
print('\n'.join(out))
