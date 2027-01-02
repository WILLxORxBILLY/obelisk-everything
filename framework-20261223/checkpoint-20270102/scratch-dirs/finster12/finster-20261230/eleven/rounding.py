#!/usr/bin/env python3
"""usage: python3 rounding.py kernel_all.json [cells per core]      about 1 minute on 4 cores; needs gcc on x86 (80-bit long double), numpy, and bulk.c prepbulk.py q2.py
How large is the rounding error in bulk.c?  The proof accepts a cell only if its bound is >= 1e-8.
1 worst case for the corner values: sum |M| |f| |f'| over the space of points, times the number of operations
2 measured: the same cells in double (built as in the proof) and in 80-bit arithmetic, where the coefficients of K come from the exact numbers to 30 digits.  The multiplier step is off here, so that both builds take the same path
3 the proof loop itself in 80-bit arithmetic, multiplier step on, on 100 pairs of boxes spread over all 320,400
NOT covered: a worst case for the curvature part (only measured in 2), and local6.c (its threshold is 1e-5)."""
import sys, os, re, subprocess, tempfile, time, numpy as np
from decimal import Decimal, getcontext
import prepbulk
here = os.path.dirname(os.path.abspath(__file__)); L = np.longdouble

def exact30(x): getcontext().prec = 50; d = lambda f: Decimal(f.numerator)/Decimal(f.denominator); return format(+(d(x.a)+d(x.b)*Decimal(2).sqrt()), '.30e')
def coefficients(fn, tmp):
    prepbulk.prep(fn, tmp+'/kd.txt', (0., 0., 0., 9.)); s = open(here+'/prepbulk.py').read()     # same exact change of basis, but 30 digits
    for a, b in (("Z=[[float(x) for x in r] for r in Z]; big=max(big,max(abs(x) for r in Z for x in r))", "Z=[[exact30(x) for x in r] for r in Z]"), ("map(repr,r)", "r")): assert s.count(a) == 1; s = s.replace(a, b)
    ns = {'exact30': exact30, '__name__': 'x'}; exec(s, ns); ns['prep'](fn, tmp+'/kl.txt', (0., 0., 0., 9.)); t = open(tmp+'/kl.txt').read().split('\n', 1); open(tmp+'/kp.txt', 'w').write('0.01 0.01 0.65 1.35\n'+t[1])
def build(tmp):
    s = open(here+'/bulk.c').read()
    for a, b in (('printf("%d %.9g ",ps,v);', 'printf("%d %.21Lg ",ps,(long double)v);'), ('printf("%d %.9g\\n",k0,gmin);', 'printf("%d %.21Lg\\n",k0,(long double)gmin);'), ('cn<4&&res<TOL', 'cn<NCN&&res<TOL'), ('least %.1e time %.0f\\n",done,okp,openp,cells,tabs,least,omp_get_wtime()-t0)', 'least %.1Le\\n",done,okp,openp,cells,tabs,(long double)least)'), ('#define NF 64', '#define NF 64\nstatic int NCN=MULT;')): assert s.count(a) == 1, a; s = s.replace(a, b)
    open(tmp+'/d.c', 'w').write(s); t = re.sub(r'\bdouble\b', 'REAL', s).replace('(long REAL)', '(long double)').replace('%lf', '%Lf').replace('#pragma omp simd', ' '); assert t.count('#include <math.h>') == 1
    open(tmp+'/l.c', 'w').write(t.replace('#include <math.h>', '#include <math.h>\n#include <tgmath.h>\n#undef I\ntypedef long double REAL;'))
    for src, exe, fl in (('d.c', 'd', ['-O3', '-ffast-math', '-DMULT=0']), ('l.c', 'l', ['-O2', '-DMULT=0']), ('l.c', 'p', ['-O2', '-DMULT=4'])): subprocess.check_call(['gcc', *fl, '-march=native', '-fopenmp', '-w', '-o', tmp+'/'+exe, tmp+'/'+src, '-lm'])
def worst(tmp):
    f = open(tmp+'/kd.txt').read().split(); p = 4; W = dict(A=20, B=4, C=1, D=6, E=3, F=3, G=1, R=1); w, d, m = [x.ravel() for x in np.meshgrid(np.linspace(0, 1, 201), np.linspace(-.4375, .625, 171), np.linspace(0, .25, 51), indexing='ij')]; k = ((w-2*d)**2+2*d*d <= 1.6) & (d*d <= (1-w*w)/2+.1); w, d, m = w[k], d[k], m[k]; H = 1-w*w-2*d*d+2*w*d-4*m; tot = 0
    for n in 'ABCDEFGR':
        q = int(f[p]); p += 1; fs = np.array(f[p:p+3*q], int).reshape(q, 3); p += 3*q; M = np.array(f[p:p+q*q], float).reshape(q, q); p += q*q; mx = np.array([(np.abs(H)**a*np.abs(d)**b*np.abs(w-.5)**i).max() for a, b, i in fs])*1.05; tot += W[n]*(np.abs(M)*np.outer(mx, mx)).sum()
    u = 2.**-53; n = 2*64+40; return tot*n*u/(1-n*u)
def measure(tmp, sd, want):
    r = np.random.default_rng(sd); n = 6*want; w = r.random(n); w[r.random(n) < .1] = 0.; P = (1-w*w)/2; d = r.uniform(-.43, .6, n); m = r.random(n)**2*.25; ok = ((w-2*d)**2+2*d*d <= 1.05) & (d*d <= P+.02) & (2*m <= P-d*d+w*d-abs(d)*np.sqrt(np.maximum(0, 1-2*d*d))+.02); q = np.c_[w, m, d][ok]; k = min(want, len(q)//2); a, b = q[:k], q[k:2*k]; e = r.random(k) < .4; b[e] = a[e]
    U = lambda p: (1-p[:, 0]**2)/2-p[:, 2]**2-p[:, 1]; lo = 4*np.maximum(a[:, 1]*U(a)*b[:, 1]*U(b), 0)**.25; hi = np.sqrt((1+a[:, 0]**2)*(1+b[:, 0]**2)); s = np.where(r.random(k) < .4, lo, lo+(hi-lo)*r.random(k)); hh = 2.**-r.integers(5, 18, k); C = np.round(np.c_[a, b, s]*2**18)/2**18; C[:, [1, 4]] = np.maximum(C[:, [1, 4]], hh[:, None]/2); C[:, 6] = np.maximum(C[:, 6], hh); inp = '\n'.join(' '.join('%.17g' % x for x in np.r_[c, h]) for c, h in zip(C, hh)); out = []
    for md in 'DE':     # D: general bound ; E: bound on the surface S = 4 sqrt D, one value for each pole
        A, B = [subprocess.run([tmp+'/'+x, tmp+'/k'+x+'.txt', md], input=inp, capture_output=True, text=True).stdout.split('\n')[:k] for x in 'dl']; D = []; miss = 0
        for x, y in zip(A, B):
            x, y = x.split(), y.split(); c = [1] if md == 'D' else range(1, len(x)-2, 2)
            if len(x) != len(y): miss += 1; continue
            for i in c:
                p, q = L(x[i]), L(y[i])
                if (p < 1e8) != (q < 1e8): miss += 1
                elif p < 1e8: D.append(float(abs(p-q)))
        out += [len(D), max(D), float(np.median(D)), miss]
    print(*out)
if __name__ == '__main__':
    if len(sys.argv) > 4 and sys.argv[1] == 'part': measure(sys.argv[2], int(sys.argv[3]), int(sys.argv[4])); sys.exit()
    t0 = time.time(); want = sys.argv[2] if len(sys.argv) > 2 else '2500'; tmp = tempfile.mkdtemp(); coefficients(os.path.abspath(sys.argv[1]), tmp); build(tmp); wc = worst(tmp); print('1 worst case for the corner values: %.1e' % wc, flush=True)
    ps = [subprocess.Popen([sys.executable, os.path.abspath(__file__), 'part', tmp, str(s), want], stdout=subprocess.PIPE, text=True) for s in (11, 12, 13, 14)]; R = np.array([list(map(float, p.communicate()[0].split())) for p in ps]); g = True
    for nm, c in (('general bound', 0), ('surface bound', 4)): print('2 %s: %d cells, largest |double - 80 bit| %.1e, median %.0e, cells where only one build gives a bound: %d' % (nm, R[:, c].sum(), R[:, c+1].max(), np.median(R[:, c+2]), R[:, c+3].sum()), flush=True); g &= R[:, c+1].max() < 1e-9 and R[:, c+3].sum() == 0
    o = subprocess.run([tmp+'/p', tmp+'/kp.txt', '101', '3203', '60', tmp+'/open.txt'], capture_output=True, text=True).stdout.strip(); print('3 proof loop in 80-bit arithmetic:', o); w = o.split(); g &= w[w.index('done')+1] == w[w.index('proved')+1] == '100'
    print('OK: every error found is far below the threshold 1e-8' if g and wc < 1e-9 else 'CHECK THIS', '  %.0f s' % (time.time()-t0))
