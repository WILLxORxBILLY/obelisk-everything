#!/usr/bin/env python3
"""Proves, at the price kappa written in the kernel file, two cells: EVERY finite set of points (any four eigenvalues that Finster's space allows) has action >= 16/5 + 144/5 kappa, the value of the ten words.
usage: python3 allpoints.py kernel_7_50.json          needs gcc, numpy, mpmath and the files q2.py exactfull.py forcedcheck.py prep4.py jets6.py local6.py local6.c prepbulk.py bulk.c
       add  exact  for step 1 only,  or  quick  for steps 1 and 2.
1 exact numbers a+b sqrt2: the kernel K touches L at the three word relations with zero slope in every direction; K - V is a positive kernel that vanishes on the words
2 near the words (|w-w0|, xi, |dl| <= 0.01): slack / distance^2 > 0 in six dimensions (local6), and the slopes in S that reduce everything there to it (bulk L)
3 everywhere else: slack > 0 on boxes that cover all pairs of points and all S (bulk).  New here: where a pole alone fails, bulk uses the two trace limits on e3, on slices of the trace and of the larger pair product (THIRTEEN.md)."""
import sys, os, subprocess, tempfile, time, shutil
from q2 import *
import exactfull as X, prepbulk
R1, SB, SL = .01, .65, 1.35
if __name__ == '__main__':
    fn = os.path.abspath(sys.argv[1]); here = os.path.dirname(os.path.abspath(__file__)); t0 = time.time(); C, FS, K = X.fromjson(fn); print('kappa =', C['kappa'], '  value of the ten words =', C['V'])
    bad = [name for d, r, name in X.linear(FS) if not (sum((v*K[n][(p, q)] for (n, p, q), v in d.items() if (p, q) in K[n]), Q2(0))-r).zero()]; print('touches L at the words with zero slope in every direction, exactly:', not bad); ok = not bad and X.pos(X.blocks(K, FS)); print('step 1:', ok, '%.0f s' % (time.time()-t0), flush=True)
    if not ok: sys.exit('FAILED in step 1')
    if 'exact' in sys.argv: sys.exit()
    tmp = tempfile.mkdtemp(); [subprocess.check_call(['gcc', '-O3', '-march=native', '-ffast-math', '-fopenmp', '-w', '-o', tmp+'/'+n, here+'/'+n+'.c', '-lm']) for n in ('local6', 'bulk')]; prepbulk.prep(fn, tmp+'/k.txt', (R1, R1, SB, SL)); shutil.copy(here+'/local6.py', tmp); env = dict(os.environ, R1=str(R1), PYTHONPATH=here)
    r = subprocess.run([sys.executable, tmp+'/local6.py', fn, '3000'], capture_output=True, text=True, cwd=tmp, env=env).stdout; print(r.strip(), flush=True); l = subprocess.run([tmp+'/bulk', tmp+'/k.txt', 'L', '3'], capture_output=True, text=True).stdout; print(l.strip()); ok = r.count('PROVED') == 3 and 'OPEN' not in r and l.startswith('PROVED'); print('step 2:', ok, '%.0f s' % (time.time()-t0), flush=True)
    if not ok: sys.exit('FAILED in step 2')
    if 'quick' in sys.argv: sys.exit()
    # pass 1: at most 4 s per pair of boxes ; pass 2: the pairs that were left open, at most 2000 s each
    def bulk(where, sec, out):
        b = subprocess.run([tmp+'/bulk', tmp+'/k.txt', where, '1', sec, out, 'progress'], stdout=subprocess.PIPE, text=True).stdout; print(b.strip(), flush=True); w = b.split('pairs done')[1].split(); return int(b.split('pairs')[1].split()[0]), int(w[0]), int(w[2]), int(w[4])
    tot, n, p, o = bulk('0', '4', tmp+'/open1.txt'); assert n == tot == p+o and p+o == n
    if o:
        ids = [l.split()[-1] for l in open(tmp+'/open1.txt')]; assert len(set(ids)) == o; open(tmp+'/ids.txt', 'w').write('\n'.join(ids)); shutil.copy(tmp+'/open1.txt', 'open1.txt'); _, n2, p2, o = bulk('@'+tmp+'/ids.txt', '2000', 'open2.txt'); assert n2 == len(ids); p += p2
    done = p == tot and o == 0; print('step 3:', done, '%.0f s' % (time.time()-t0))
    print('PROVED: at kappa = %s, for two cells, every finite set of points has action >= %s = the ten words' % (C['kappa'], C['V']) if done else 'NOT PROVED')
