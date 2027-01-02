#!/usr/bin/env python3
"""Proves, at kappa = 1/8: every finite set of points made of two cells side by side, with any two radii >= 1 for each point, has action >= 34/5 = the value of the ten words.
usage: python3 sidecheck.py kernel_side.json          needs gcc, numpy and the files q2.py exactside.py forcedcheck.py prep4.py jets.py local10.py prep10.py side.c
       add  exact  for step 1 only,  or  quick  for steps 1 and 2.
1 exact numbers a+b sqrt2: K touches L at the three word relations with zero slope; K - V is a positive kernel that vanishes on the words
2 near the words: slack / distance^2 > 0 (local10.py), and the slopes that reduce everything there to step 2 (side.c L)
3 everywhere else: slack > 0 on cells that cover everything (side.c B)"""
import sys, json, os, subprocess, tempfile, time, random
from concurrent.futures import ThreadPoolExecutor
from q2 import *
import exactside as X, prep10
if __name__ == '__main__':
    fn = os.path.abspath(sys.argv[1]); t0 = time.time(); here = os.path.dirname(os.path.abspath(__file__)); C, FS, K = X.fromjson(fn); X.V = V = F(C['V']); assert C['kappa'] == '1/8' and V == F(34, 5)
    bad = [name for d, r, name in X.linear(FS) if not (sum((v*K[n][(p, q)] for (n, p, q), v in d.items() if (p, q) in K[n]), Q2(0))-r).zero()]; print('touches L at the words with zero slope, exactly:', not bad); ok = not bad
    ok &= X.pos(X.blocks(K, FS)); print('step 1:', ok, '%.0f s' % (time.time()-t0), flush=True)
    if not ok: sys.exit('FAILED in step 1')
    if 'exact' in sys.argv: sys.exit()
    tmp = tempfile.mkdtemp(); subprocess.check_call(['gcc', '-O3', '-march=native', '-ffast-math', '-w', '-o', tmp+'/side', here+'/side.c', '-lm']); info = prep10.prep(fn, tmp+'/k.txt')
    r = subprocess.run([sys.executable, here+'/local10.py', fn], capture_output=True, text=True, env=dict(os.environ, OMP_NUM_THREADS='1')).stdout; print(r.strip()); l = subprocess.run([tmp+'/side', tmp+'/k.txt', 'L'], capture_output=True, text=True).stdout; print(l.strip()); ok = 'LOCAL PROVED' in r and l.count('PROVED') == 2 and 'OPEN' not in l
    print('step 2:', ok, '%.0f s' % (time.time()-t0), flush=True)
    if not ok: sys.exit('FAILED in step 2')
    if 'quick' in sys.argv: sys.exit()
    SL = 64; jobs = [(i, j, k) for i in range(4) for j in range(i, 4) for k in range(SL)]; random.seed(1); random.shuffle(jobs); done = [0, 0]; lim = next((a for a in sys.argv[2:] if a.isdigit()), '7200')
    def run(j):
        s = subprocess.run([tmp+'/side', tmp+'/k.txt', 'B', *map(str, j), str(SL), lim], capture_output=True, text=True).stdout.strip(); done[0] += 1; done[1] += s.startswith('PROVED')
        if done[0] % 50 == 0 or not s.startswith('PROVED'): print('  %d of %d blocks done, %d proved, %.0f s   %s' % (done[0], len(jobs), done[1], time.time()-t0, '' if s.startswith('PROVED') else s), file=sys.stderr, flush=True)
        return s
    with ThreadPoolExecutor(os.cpu_count()) as ex: res = list(ex.map(run, jobs))
    good = [s for s in res if s.startswith('PROVED')]; print('step 3: blocks proved %d of %d, cells %d, %.0f s' % (len(good), len(jobs), sum(int(s.split()[6]) for s in good), time.time()-t0)); [print(s) for s in [s for s in res if not s.startswith('PROVED')][:5]]
    print('PROVED: at kappa = 1/8 every finite set of side-by-side points, any two radii, has action >= 34/5 = the ten words' if len(good) == len(jobs) else 'NOT PROVED')
