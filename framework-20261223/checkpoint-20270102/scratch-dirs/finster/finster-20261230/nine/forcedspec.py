#!/usr/bin/env python3
"""usage: python3 forcedspec.py [seed]   Test of the two reductions with random coefficients, no kernel involved.
1) forced spectra: for same-sign spectra with given S, top, bot, no spectrum gives P2 e2 + P3 e3 above the best of the two forced kinds.
2) sign lemma: if D + E + tB >= |g| rho/2 at both ends, D >= 0 and both corrected poles hold, then K <= L at any signs."""
import sys, numpy as np
r = np.random.default_rng(int(sys.argv[1]) if len(sys.argv) > 1 else 1); worst = -9; close = 9; cnt = 0
for _ in range(400):
    T = r.random()**2; Tb = T*r.random()**r.choice([.5, 1, 3]); D = np.sqrt(T*Tb); S = 4*np.sqrt(D)*(1+r.random()**2*r.choice([.1, 1, 4])); P2 = r.random()+.05; P3 = P2/S*r.uniform(-1, 3); rho = np.sqrt(T); Z = T*Tb
    # all spectra: p in [D, T], p' = Z/p, alpha in [2 sqrt p, S - 2 sqrt p']
    p = D*(T/D)**r.random(20000); p[:200] = T; q = Z/p; lo, hi = 2*np.sqrt(p), S-2*np.sqrt(q); k = hi >= lo; u = r.random(20000); u[::7] = 0; a = (lo+(hi-lo)*u)[k]; p, q = p[k], q[k]; b = S-a; val = P2*(a*b+p+q)+P3*(p*b+q*a)
    R = np.sqrt(D)*(rho/np.sqrt(D))**np.linspace(0, 1, 4001); Q = Z/R**2; ok = S-2*R >= 2*np.sqrt(Q)-1e-12; R, Q = R[ok], Q[ok]; f1 = (P2*(2*R*(S-2*R)+R**2+Q)+P3*(R**2*(S-2*R)+Q*2*R)).max() if len(R) else -9
    al = S/2-P3*(T-Tb)/(2*P2); f2 = P2*(S*S/4+T+Tb)+P3*(T+Tb)*S/2+P3**2*(T-Tb)**2/(4*P2) if al >= 2*rho else -9
    if len(val): cnt += len(val); worst = max(worst, val.max()-max(f1, f2)); close = min(close, max(f1, f2)-val.max())
print('forced spectra: %d random spectra, largest excess over the two forced kinds %.1e (must be <= ~1e-7, the grid step)' % (cnt, worst))
n = 400000; bad = 0; used = 0; least = 9
for _ in range(5):
    A, B, Cc, Dd, E, Fc, G = [r.normal(size=n)*s for s in (.4, .4, .4, .5, .5, .5, 1)]; Dd = np.abs(Dd); T = r.random(n); Tb = T*r.random(n); D = np.sqrt(T*Tb); p = D*(T/D)**r.random(n); q = T*Tb/p; cx = r.random((n, 2))
    m1, m2 = r.uniform(-1, 1, (2, n)); m1 = np.where(cx[:, 0] < .5, np.sign(m1), m1); m2 = np.where(cx[:, 1] < .5, np.sign(m2), m2); sa = 2*np.sqrt(p)*np.where(np.abs(m1) == 1, 1+r.random(n), 1); sb = 2*np.sqrt(q)*np.where(np.abs(m2) == 1, 1+r.random(n), 1); al, be = m1*sa, m2*sb; S = sa+sb; t = al+be; g = A-B+Cc; h = np.sqrt(T)/2
    K = lambda e1, e2, e3: A*(e1**3-2*e1*e2+e3)+B*(e1*e2-e3)+Cc*e3+Dd*(e1**2-e2)+E*e2+Fc*e1; e2, e3 = sa*sb+p+q, p*sb+q*sa; Kp, Km, K0 = K(S, e2, e3), K(-S, e2, -e3), K(t, al*be+p+q, p*be+q*al)
    c = Dd+E+t*B >= np.abs(g)*h; at = np.abs(t); s = np.sign(t); corr = 2*S*(S-at)*np.minimum(0, Dd+t*A); L = np.maximum(np.where(s >= 0, Kp, Km)-corr, np.where(s >= 0, Km, Kp)); d = (L-K0)[c]; used += c.sum(); bad += (d < -1e-9).sum(); least = min(least, d.min())
print('sign lemma: %d random cases, violations %d, least margin %.1e' % (used, bad, least))
