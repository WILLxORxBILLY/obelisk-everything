#!/usr/bin/env python3
"""Proves, at the price kappa written in the kernel file, two cells: EVERY finite set of points (any four eigenvalues that Finster's space allows) has action >= 16/5 + 144/5 kappa, the value of the ten words.
usage: python3 allpoints.py kernel_3_20.json          needs gcc, numpy, mpmath and the files q2.py exactfull.py forcedcheck.py prep4.py jets6.py local6.py local6.c prepbulk.py bulk.c
       add  exact  for step 1 only,  or  quick  for steps 1 and 2.
       finished parts are saved in kernel_....state.json ; the same command goes on from there.  Delete that file to start again.
1 exact numbers a+b sqrt2: the kernel K touches L at the three word relations with zero slope in every direction; K - V is a positive kernel that vanishes on the words
2 near the words (|w-w0|, xi, |dl| <= 0.02): slack / distance^2 > 0 in six dimensions (local6), and the slopes in S that reduce everything there to it (bulk L)
3 everywhere else: slack > 0 on boxes that cover all pairs of points and all S (bulk).  New here: where a pole alone fails, bulk uses the two trace limits on e3, on slices of the trace and of the larger pair product (THIRTEEN.md, FOURTEEN.md)."""
import json, sys, os, subprocess, tempfile, time, shutil, hashlib
from q2 import *
import exactfull as X, prepbulk
R1, SB, SL = .02, .65, 1.35
if __name__ == '__main__':
    fn = os.path.abspath(sys.argv[1]); here = os.path.dirname(os.path.abspath(__file__)); t0 = time.time(); C, FS, K = X.fromjson(fn); print('kappa =', C['kappa'], '  value of the ten words =', C['V'])
    bad = [name for d, r, name in X.linear(FS) if not (sum((v*K[n][(p, q)] for (n, p, q), v in d.items() if (p, q) in K[n]), Q2(0))-r).zero()]; print('touches L at the words with zero slope in every direction, exactly:', not bad); ok = not bad and X.pos(X.blocks(K, FS)); print('step 1:', ok, '%.0f s' % (time.time()-t0), flush=True)
    if not ok: sys.exit('FAILED in step 1')
    if 'exact' in sys.argv: sys.exit()
    tmp = tempfile.mkdtemp(); [subprocess.check_call(['gcc', '-O3', '-march=native', '-fno-math-errno', '-fno-trapping-math', '-fno-signed-zeros', '-ffinite-math-only', '-fopenmp', '-w', '-o', tmp+'/'+n, here+'/'+n+'.c', '-lm']) for n in ('local6', 'bulk')]; prepbulk.prep(fn, tmp+'/k.txt', (R1, R1, SB, SL)); shutil.copy(here+'/local6.py', tmp); env = dict(os.environ, R1=str(R1), PYTHONPATH=here)
    r = subprocess.run([sys.executable, tmp+'/local6.py', fn, '3000'], capture_output=True, text=True, cwd=tmp, env=env).stdout; print(r.strip(), flush=True); l = subprocess.run([tmp+'/bulk', tmp+'/k.txt', 'L', '3'], capture_output=True, text=True).stdout; print(l.strip()); ok = r.count('PROVED') == 3 and 'OPEN' not in r and l.startswith('PROVED'); print('step 2:', ok, '%.0f s' % (time.time()-t0), flush=True)
    if not ok: sys.exit('FAILED in step 2')
    if 'quick' in sys.argv: sys.exit()
    # pass 1: at most 4 s per pair of boxes, in 8 parts ; pass 2: the pairs that were left open, at most 2 hours each, in parts of 24.  Each finished part is saved, so a stopped run can go on.
    key = hashlib.sha256(b''.join(open(f, 'rb').read() for f in (here+'/bulk.c', tmp+'/k.txt'))).hexdigest(); sf = os.path.basename(fn)[:-5]+'.state.json'; st = json.load(open(sf)) if os.path.exists(sf) else {}
    if st.get('key') != key: st = {'key': key, 'one': {}, 'two': {}}
    elif st['one']: print('going on from saved parts:', len(st['one']), 'of pass 1,', len(st['two']), 'of pass 2', flush=True)
    def part(where, step, sec):
        b = subprocess.run([tmp+'/bulk', tmp+'/k.txt', where, str(step), sec, tmp+'/open.txt', 'x'], stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, text=True).stdout; w = b.split('pairs done')[1].split(); ids = [l.split()[-1] for l in open(tmp+'/open.txt')]
        n, p, o, c = int(w[0]), int(w[2]), int(w[4]), int(w[6]); assert n == p+o and len(set(ids)) == o; return int(b.split('pairs')[1].split()[0]), n, p, o, c, ids
    def save(): open(sf+'~', 'w').write(json.dumps(st)); os.replace(sf+'~', sf)
    for k in range(8):
        if 'all' not in st['one'] and str(k) not in st['one']: st['one'][str(k)] = part(str(k), 8, '4'); save(); print('pass 1 part', k+1, 'of 8: pairs, proved, open, boxes', st['one'][str(k)][1:5], '%.0f s' % (time.time()-t0), flush=True)
    O = list(st['one'].values()); tot = O[0][0]; n = sum(x[1] for x in O); p = sum(x[2] for x in O); ids = sorted((i for x in O for i in x[5]), key=int); cells = sum(x[4] for x in O); assert n == tot == 320400 and len(set(ids)) == len(ids) == n-p; print('pass 1: pairs', n, 'proved', p, 'open', len(ids), 'boxes', cells, flush=True); left = []
    for k in range(0, len(ids), 24):
        q = ids[k:k+24]; name = ' '.join(q)
        if name not in st['two']: open(tmp+'/ids.txt', 'w').write('\n'.join(q)); st['two'][name] = part('@'+tmp+'/ids.txt', 1, '7200'); save()
        r = st['two'][name]; assert r[1] == len(q); p += r[2]; cells += r[4]; left += r[5]; print('pass 2 pairs', k+1, 'to', k+len(q), ': proved', r[2], 'open', r[3], 'boxes', r[4], '%.0f s' % (time.time()-t0), flush=True)
    o = len(left); print('all pairs', tot, 'proved', p, 'open', o, 'boxes', cells)
    done = p == tot and o == 0; print('step 3:', done, '%.0f s' % (time.time()-t0))
    print('PROVED: at kappa = %s, for two cells, every finite set of points has action >= %s = the ten words' % (C['kappa'], C['V']) if done else 'NOT PROVED')
