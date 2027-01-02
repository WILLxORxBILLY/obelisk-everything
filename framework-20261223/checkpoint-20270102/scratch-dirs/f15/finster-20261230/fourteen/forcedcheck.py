#!/usr/bin/env python3
"""Proves, at kappa = 1/8, for every finite set of points of a family: action >= V.
usage: python3 forcedcheck.py kernel_H.json          points with one cell at radius 1:  V = 34/5 = 100% of the ten words, 10 seconds
       python3 forcedcheck.py kernel_93.json         all points (four free eigenvalues): V = 93% of the ten words, longer
       add  exact  to run only step 1.   Needs gcc, forced.c and prep4.py in the same folder.
Step 1, exact fractions: K - V is a positive kernel (one matrix for each level of U(4)), and R >= 0.
Step 2, forced.c: K <= L for every pair, on cells that cover everything. Mode S: the sign conditions. Mode P: both poles, every S, every forced spectrum."""
import sys, json, os, subprocess, tempfile, time
from fractions import Fraction as F
from concurrent.futures import ThreadPoolExecutor
import prep4
LAB = 'THO'
add = lambda d, key, v: d.__setitem__(key, d.get(key, 0)+v)
# ---- functions of one point: dict {(kind, labels, power of w): coefficient}; labels = sorted tuple; level 0 plain functions carry 2 labels
srt = lambda a: tuple(sorted(a, key=LAB.index))
def times(f, K, i):                              # multiply by theta_K w^i
    return {(kd, srt(l+(K,)), p+i): v for (kd, l, p), v in f.items()}
def fill(f):                                     # plain level-0 functions: multiply by T+H+O until 2 labels
    o = {}
    for (kd, l, p), v in f.items():
        if kd == '1' and len(l) == 1:
            for m in LAB: add(o, (kd, srt(l+(m,)), p), v)
        else: add(o, (kd, l, p), v)
    return o
def fn(kind, coeffs, lab=()): return {(kind, tuple(lab), p): F(v) for p, v in coeffs.items()}
def plus(*fs):
    o = {}
    for f in fs:
        for q, v in f.items(): add(o, q, v)
    return o
sc = lambda f, c: {q: v*c for q, v in f.items()}
Ph = {0: F(1, 2), 2: F(-1, 2)}                   # P/N^2
# ---- the five invariants as sums of  coefficient * f(x) g(x') [block]
tau = fn('tau', {0: F(1, 3)})
z = {'h2': fn('1', {0: F(1, 2), 2: F(5, 2)}), 'e2': fn('1', {0: F(-1, 2), 2: F(3, 2)}), 'h3': plus(fn('1', {1: F(3, 2), 3: F(5, 2)}), tau), 's21': plus(fn('1', {1: F(-1, 2), 3: F(5, 2)}), sc(tau, -1)), 'e3': plus(fn('1', {1: F(-1, 2), 3: F(1, 2)}), tau)}
v15 = lambda c0, c1, cE, c3: plus(fn('X', {0: F(c0, 12), 2: (F(c1)+F(c0, 3))/4}), fn('E', {1: F(cE, 2)}), fn('E3', {0: F(c3)}))
h15, e15 = v15(9, 18, 7, 1), v15(-3, 2, -1, 1); sg = [v15(6, 8, 0, 0), v15(0, 24, 4, 0), v15(3, 10, 7, 1)]
G = [[F(107, 336), F(-3, 32), F(1, 168)], [F(-3, 32), F(7, 64), F(-1, 16)], [F(1, 168), F(-1, 16), F(11, 84)]]
a2, b2 = plus(fn('X', {1: 3}), fn('E', {0: 1})), plus(fn('X', {1: 1}), fn('E', {0: -1}))
XX = lambda c, d: plus(fn('XX', {1: c}), fn('EX', {0: d}))
INV = {'h2': [('0', z['h2'], z['h2'], F(1, 10)), ('15', a2, a2, F(1, 6)), ('84', fn('XX', {0: 1}), fn('XX', {0: 1}), F(1))],
       'e2': [('0', z['e2'], z['e2'], F(1, 6)), ('15', b2, b2, F(1, 2)), ('20', fn('W', {0: 1}), fn('W', {0: 1}), F(1))],
       'h3': [('0', z['h3'], z['h3'], F(1, 20)), ('15', h15, h15, F(1, 21)), ('84', XX(2, 1), XX(2, 1), F(1, 2)), ('300', fn('Y', {0: 1}), fn('Y', {0: 1}), F(1))],
       's21': [('0', z['s21'], z['s21'], F(1, 20))]+[('15', sg[i], sg[j], G[i][j]) for i in range(3) for j in range(3)]+[('15', h15, h15, F(-1, 21)), ('84', XX(1, -1), XX(1, -1), F(1, 2)), ('20', fn('W', {1: 1}), fn('W', {1: 1}), F(3, 2)), ('265', fn('Z', {0: 1}), fn('Z', {0: 1}), F(1))],
       'e3': [('0', z['e3'], z['e3'], F(1, 4)), ('15', e15, e15, F(1))]}

def blocks(K, V, onlyH):
    """K[n] = (functions H^a O^b w^i, symmetric matrix of fractions) for n in A,B,C,D,E,F,G,R"""
    BL = {}; one = lambda k, lev: [(lev, {(k, (), 0): F(1)}, {(k, (), 0): F(1)}, F(1))]
    src = {'A': INV['h3'], 'B': INV['s21'], 'C': INV['e3'], 'D': INV['h2'], 'E': INV['e2'], 'F': one('X', '15'), 'G': one('1', '0'), 'R': one('E', '15')}
    for n, (fs, M) in K.items():
        for i, fa in enumerate(fs):
            for j, fb in enumerate(fs):
                if M[i][j]:
                    for b, f, g, c in src[n]:
                        d = BL.setdefault(b, {})
                        for (kd, _, p), x in f.items():
                            for (ke, _, q), y in g.items():
                                if onlyH and 'tau' in (kd, ke): continue      # tau = tr X^3 = 0 when one cell has radius 1: the eigenvalues of X come in pairs +-
                                r, s = (kd, fa[0], fa[1], fa[2]+p), (ke, fb[0], fb[1], fb[2]+q); d[(r, s)] = d.get((r, s), 0)+M[i][j]*x*y*c
    k = ('1', 0, 0, 2); BL['0'][(k, k)] = BL['0'].get((k, k), 0)-V/16; return BL                     # V = V * (N w/2)(N' w'/2), and everything is divided by N^2 N'^2
def pd(d):
    rows=sorted({r for (r,c),v in d.items() if v}); n=len(rows); ix={r:i for i,r in enumerate(rows)}; A=[[F(0)]*n for _ in range(n)]
    for (r,c),v in d.items():
        if v: A[ix[r]][ix[c]]+=v
    for i in range(n):
        for j in range(i): A[i][j]=A[j][i]=(A[i][j]+A[j][i])/2   # symmetrised: the form is the same
    piv=[]
    for p in range(n):
        piv.append(A[p][p])
        if piv[-1]<=0: return False,n,piv
        for i in range(p+1,n):
            f=A[i][p]/A[p][p]
            if f:
                for j in range(p,n): A[i][j]-=f*A[p][j]
    return True,n,piv

if __name__ == '__main__':
    cert = sys.argv[1]; C = json.load(open(cert)); V = F(C['V']); den = C['den']; assert C['kappa'] == '1/8'; H = C['family'] == 'H'; t0 = time.time()
    K = {n: ([tuple(f) for f in fs], [[F(v, den) for v in r] for r in M]) for n, (fs, M) in C['K'].items()}; assert sorted(K) == list('ABCDEFGR')
    ok = all(M[i][j] == M[j][i] for fs, M in K.values() for i in range(len(fs)) for j in range(i)); print('symmetric:', ok); assert all(f[0]+f[1] <= 1 for fs, _ in K.values() for f in fs)
    B = blocks(K, V, H)
    for b in sorted(B, key=int): g, n, p = pd(B[b]); ok &= g; print('level %3s  size %2d  positive definite: %s  (least pivot %.1e)' % (b, n, g, min(p)))
    fs, M = K['R']; assert all(f[2] <= 1 for f in fs); g = lambda f, p: F(p[1])**f[0]*F(p[2])**f[1]*F(p[0])**f[2]; pts = [(w, h, o) for w in (0, 1) for h, o in ((0, 0), (1, 0), (0, 1))]
    r = min(sum(M[i][j]*g(fi, p)*g(fj, q) for i, fi in enumerate(fs) for j, fj in enumerate(fs)) for p in pts for q in pts); ok &= r >= 0; print('R >= 0 at all corners, so everywhere:', r >= 0)
    if not ok: sys.exit('FAILED in step 1')
    if 'exact' in sys.argv: sys.exit()
    here = os.path.dirname(os.path.abspath(__file__)); tmp = tempfile.mkdtemp(); subprocess.check_call(['gcc', '-O3', '-march=native', '-fno-math-errno', '-fno-trapping-math', '-fno-signed-zeros', '-ffinite-math-only', '-w', '-o', tmp+'/forced', here+'/forced.c', '-lm'])
    print('the cells pass only above the rounding bound %.1e' % prep4.prep(cert, tmp+'/k.txt')[1]); ij = [(i, j) for i in range(4) for j in range(i, 4)]; sl = 32 if H else 128; x = 'H' if H else ''
    jobs = [('S'+x, i, j, 0, 1) for i, j in ij]+[('P'+x, i, j, k, sl) for i, j in ij for k in range(sl)]; lim = next((a for a in sys.argv[2:] if a.isdigit()), '7200')
    done = [0, 0]
    def run(j):
        s = subprocess.run([tmp+'/forced', tmp+'/k.txt', *map(str, j), lim], capture_output=True, text=True).stdout.strip(); done[0] += 1; done[1] += s.startswith('PROVED')
        if done[0] % 100 == 0 or not s.startswith('PROVED'): print('  %d of %d blocks done, %d proved, %.0f s   %s' % (done[0], len(jobs), done[1], time.time()-t0, '' if s.startswith('PROVED') else s), file=sys.stderr, flush=True)
        return s
    with ThreadPoolExecutor(os.cpu_count()) as ex: res = list(ex.map(run, jobs))
    good = [s for s in res if s.startswith('PROVED')]; print('blocks proved: %d of %d, cells %d, %.0f s' % (len(good), len(jobs), sum(int(s.split()[6]) for s in good), time.time()-t0))
    [print(s) for s in [s for s in res if not s.startswith('PROVED')][:5]]
    who = 'points that each have one cell at radius 1' if H else 'points'
    print('PROVED: at kappa = 1/8 every finite set of %s has action >= %s = %.4f, %.2f%% of the ten words (34/5)' % (who, V, V, 100*V/F(34, 5)) if len(good) == len(jobs) else 'NOT PROVED')
