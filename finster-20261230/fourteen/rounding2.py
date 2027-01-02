#!/usr/bin/env python3
"""usage: python3 rounding2.py kernel_3_20.json      needs gcc on x86 (80-bit long double), numpy
Rounding in the new part of bulk.c.  A cell is accepted only if its bound is >= 1e-8.
1 the same single bounds (one trace, one slice, given multipliers) in double, built as in the proof, and in 80-bit arithmetic: largest difference
2 the whole proof loop in 80-bit arithmetic on 100 pairs of boxes spread over all 320,400"""
import sys, os, re, subprocess, tempfile, numpy as np
import prepbulk
here = os.path.dirname(os.path.abspath(__file__)); tmp = tempfile.mkdtemp(); prepbulk.prep(os.path.abspath(sys.argv[1]), tmp+'/k.txt', (.02, .02, .65, 1.35)); s = open(here+'/bulk.c').read(); a = 'printf("%.12g\\n",PR);'; assert s.count(a) == 1
open(tmp+'/d.c', 'w').write(s.replace(a, 'printf("%.21Lg\\n",(long double)PR);')); t = s.replace(a, 'printf("%.21Lg\\n",(long double)PR);').replace('least %.1e time %.0f\\n",done,okp,openp,cells,tabs,least,omp_get_wtime()-t0)', 'least %.1Le\\n",done,okp,openp,cells,tabs,(long double)least)'); t = re.sub(r'\bdouble\b', 'REAL', t).replace('(long REAL)', '(long double)').replace('%lf', '%Lf').replace('#pragma omp simd', ' ').replace('#include <math.h>', '#include <math.h>\n#include <tgmath.h>\n#undef I\ntypedef long double REAL;')
t = t.replace('atof(', '(REAL)atof('); open(tmp+'/l.c', 'w').write(t); subprocess.check_call(['gcc', '-O3', '-march=native', '-fno-math-errno', '-fno-trapping-math', '-fno-signed-zeros', '-ffinite-math-only', '-fopenmp', '-w', '-o', tmp+'/d', tmp+'/d.c', '-lm']); subprocess.check_call(['gcc', '-O2', '-march=native', '-fopenmp', '-w', '-o', tmp+'/l', tmp+'/l.c', '-lm'])
r = np.random.default_rng(5); N = 20000
def real(w, m, d): xi = (1-w*w)/2-d*d+w*d-2*m; lo = abs(d)*np.sqrt(np.maximum(1-2*d*d, 0)); return (w >= 0) & (w <= 1) & (m >= 0) & (xi >= lo) & ((w-2*d)**2+2*d*d <= 1) & (d*d <= (1-w*w)/2)
q = np.c_[r.random(8*N), r.random(8*N)**2*.25, r.uniform(-.43, .58, 8*N)*r.choice([.05, .3, 1], 8*N)]; q = q[real(*q.T)]; k = min(N, len(q)//2); a, b = q[:k], q[k:2*k]; e = r.random(k) < .35; b[e] = a[e]; hh = 2.**-r.integers(6, 16, k); s = np.sqrt((1+a[:, 0]**2)*(1+b[:, 0]**2))*r.random(k)+hh+2e-3; C = np.c_[a, b, s]; C[:, [1, 4]] = np.maximum(C[:, [1, 4]], hh[:, None]/2)
tau = np.where(r.random(k) < .4, r.choice([-1., 1.], k), r.uniform(-1, 1, k)); mp = r.choice([0, .3, 1.5], k)*r.random(k); mm = r.choice([0, .3, 1.5], k)*r.random(k); hl = r.choice([0, 0, .3, .34, .38, .42], k); h2 = np.minimum(np.where(hl > 0, hl+.06, .34), .5); km = np.where(abs(tau) < 1, r.integers(0, 2, k), 0)
inp = '\n'.join(' '.join('%.17g' % x for x in v) for v in np.c_[C, hh, tau, mp, mm, hl, h2, km]); A, B = [np.array(subprocess.run([tmp+'/'+x, tmp+'/k.txt', 'P'], input=inp, capture_output=True, text=True).stdout.split(), np.longdouble) for x in 'dl']; ok = (np.abs(A) < 1e6) & (np.abs(B) < 1e6); d = np.abs(A-B)[ok]
print('1 single bounds compared', int(ok.sum()), ' largest difference %.1e' % float(d.max()), ' the proof needs less than 1e-8;  taken a different path:', int(((np.abs(A) < 1e6) != (np.abs(B) < 1e6)).sum())); sys.stdout.flush()
o = subprocess.run([tmp+'/l', tmp+'/k.txt', '1602', '3204', '1000', tmp+'/o'], capture_output=True, text=True).stdout; print('2 80-bit run:', o.strip().split('\n')[-1])
