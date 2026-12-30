#!/usr/bin/env python3
"""Checks, in exact fractions, that every finite set of points has action >= 17/4 at kappa = 1/8 (four free eigenvalues).
usage: python3 wholecheck.py certificate_all_1_8.json [float]
Points: x = 1 + X, tr X = 0, N = |X|, w = 2/N, P = (N^2-4)/2, m1 = a1 b1, m2 = a2 b2.
        T = 2 m2/P, H = (m1-m2)/P, O = 1-T-H  (all >= 0).  Xh = X/N, E = Xh^2-1/4, E3 = traceless part of Xh E, tau = tr Xh^3.
All kernels are divided by N^2 N'^2.  s = (1+c)/2, c = <Xh,Xh'>.  This file does not import the program that found the certificate."""
import sys, json
from fractions import Fraction as F
from math import comb
C = json.load(open(sys.argv[1])); k = F(C['kappa']); V = F(C['V']); den = C['den']; al = (1+4*k)/6
LAB = 'THO'; add = lambda d, key, v: d.__setitem__(key, d.get(key, 0)+v)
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
P1 = lambda **t: plus(*[fn('1', {p: q*v for p, q in Ph.items()}, (l,)) for l, v in t.items()])    # P/N^2 * (linear function of T,H,O)
ONE = P1(T=F(1), H=F(1), O=F(1)); XP = fn('X', Ph)
# type: (coefficient of q, of t^2, of m1m1'+m2m2', of sqrt(det det'))
TY = {'E0': (al, al, 2*(1-al), 0), 'E1': (3*al, F(0), 2*(1-3*al), 0), 'E3': (F(0), k, 0, 0), 'E4': (4*k, F(0), 0, 0), 'E5': (F(0), F(1, 4)+k, F(2), 0), 'E6': (F(0), F(1, 12)+k, 0, F(4, 3)), 'E7': (F(1, 4)+3*k, F(0), 0, 1-4*k), 'E2': (F(0), F(0), 0, -16*k)}
def lower(part, name):                          # lower bound of  s*E  (part 's') or (1-s)*E (part '1'), as list of (block,f,g,coef)
    e, vr = name[:2], name[2:]; a, b, cM, cQ = TY[e]; g = 1 if part == 's' else -1; out = []
    ah, ae = a+b, b-a                            # a q + b t^2 = ah h2 + ae e2 ;  t h2 = h3+s21, t e2 = s21+e3, c = t - w w'
    for n, c, sh in (('h2', ah/2, 0), ('e2', ae/2, 0), ('h2', -g*ah/2, 1), ('e2', -g*ae/2, 1), ('h3', g*ah/2, 0), ('s21', g*(ah+ae)/2, 0), ('e3', g*ae/2, 0)):
        if c: out += [(B, times0(f, sh), times0(h, sh), c*d) for B, f, h, d in INV[n]]
    cst = lambda f, h, c: out.append(('0', f, h, c)); lin = lambda c: out.append(('15', XP, XP, c)); H1, T1 = P1(H=F(1)), P1(T=F(1))
    if cM and vr == 'A': cst(ONE, ONE, -cM*F(1, 4)); lin(-cM*g*F(1, 4)); cst(H1, H1, -cM*F(1, 2))      # s mu.mu' <= s/2 + H H'/2
    elif cM and vr == 'D': cst(ONE, ONE, -cM*F(1, 2)); lin(-cM*g*F(1, 2))                             # mu.mu' <= 1
    if cQ > 0 and vr == 'A': cst(ONE, ONE, -cQ*F(1, 8)); lin(-cQ*g*F(1, 8))                           # sqrt(mu1 mu2) <= 1/2
    elif cQ > 0: assert vr == 'B4'; l = P1(T=F(17, 16), H=F(1, 8)); cst(l, l, -cQ)                    # sqrt(mu1 mu2) <= (mu1/4+4 mu2)/2, weight <= 1
    if cQ < 0: assert part == '1'; cst(T1, T1, -cQ*F(1, 4)); cst(ONE, ONE, cQ*F(1, 8)); lin(cQ*F(1, 8)) # (1-s) sqrt sqrt' >= (T T' - s)/4
    return out
def times0(f, i): return {(kd, l, p+i): v for (kd, l, p), v in f.items()}
o1 = plus(fn('1', {0: F(1), 1: F(1)}, 'H'), fn('1', {0: F(1), 1: F(1)}, 'O')); unit = plus(*[fn('1', {0: F(1)}, l) for l in LAB])
HELP = {'E0': [('15', fn('E', {0: 1}), F(1)), ('0', o1, F(-1, 2))], 'E31': [('15', fn('E3', {0: 1}), F(1)), ('0', o1, F(-3, 8))], 'tau2': [('0', fn('tau', {0: 1}), F(1)), ('0', o1, F(-1, 2))], 'X3': [('15', fn('X', {0: 1}), F(1)), ('0', unit, F(-1))]}
def homog(B, f): # level-0 plain functions without label get (T+H+O)
    o = {}
    for (kd, l, p), v in f.items():
        if B == '0' and kd == '1' and len(l) == 0:
            for m in LAB: add(o, (kd, (m,), p), v)
        else: add(o, (kd, l, p), v)
    return o
# ---- assemble
BL = {}
def put(B, f, g, c):
    d = BL.setdefault(B, {})
    for r, x in f.items():
        for q, y in g.items():
            if x*y*c: add(d, (r, q), x*y*c/2); add(d, (q, r), x*y*c/2)
cache = {}; wt = {}
for kl, part, name, i, j, num in C['weights']:
    v = F(num, den); K, L = kl; key = (part, name); wt.setdefault((kl, part), {}).setdefault(name, []).append((i, j, v))
    if key not in cache: cache[key] = [(B, homog(B, f), homog(B, g), c) for B, f, g, c in (lower(part, name) if part != 'R' else [(B, f, f, c) for B, f, c in HELP[name[:-1]]])]
    m = 1 if (K == L and i == j) else 2          # weight = sum v (th_K w^i th'_L w'^j + transposed)
    for B, f, g, c in cache[key]: put(B, fill(times(f, K, i)), fill(times(g, L, j)), m*v*c)
pr = ['TT', 'TH', 'HH', 'TO', 'HO', 'OO']; mu = lambda a: 1 if a[0] == a[1] else 2
vt = {('1', srt(tuple(a)), 2): F(mu(a)) for a in pr}; put('0', vt, vt, -V/16)
D = 4; bern = lambda a, j: {('1', srt(tuple(a)), i): F(comb(D, j)*comb(D-j, i-j)*(-1)**(i-j)) for i in range(j, D+1)}
NNB = [bern(a, j) for a in pr for j in range(D+1)]; nnok = all(n >= 0 for _, _, n in C['nn'])
for a, b, n in C['nn']: put('0', NNB[a], NNB[b], -F(n, den))
# ---- 1. weights nonnegative, sums at most 1 (Bernstein coefficients)
Mx = 10; bt = [[F(comb(a, i), comb(Mx, i)) if a >= i else F(0) for i in range(3)] for a in range(Mx+1)]; least = F(9)
for (kl, part), ts in wt.items():
    tot = [[F(0)]*(Mx+1) for _ in range(Mx+1)]
    for name, L in ts.items():
        for a in range(Mx+1):
            for b in range(Mx+1):
                c = sum(v*(bt[a][i]*bt[b][j]+(bt[a][j]*bt[b][i] if kl[0] == kl[1] and i != j else 0)) for i, j, v in L); least = min(least, c); tot[a][b] += c
    if part != 'R': least = min(least, 1-max(map(max, tot)))
print('weights >= 0 and sums <= 1:', least >= 0, '; nonnegative kernels:', nnok); good = least >= 0 and nnok
# ---- 2. every block positive definite, by exact elimination
MAT = {}
for B in sorted(BL):
    d = {q: v for q, v in BL[B].items() if v}; rows = sorted({r for r, _ in d}); n = len(rows); ix = {r: i for i, r in enumerate(rows)}; A = [[F(0)]*n for _ in range(n)]
    for (r, q), v in d.items(): A[ix[r]][ix[q]] = v
    MAT[B] = (rows, [r[:] for r in A]); piv = []
    for p in range(n):
        piv.append(A[p][p])
        if piv[-1] <= 0: break
        for i in range(p+1, n):
            f = A[i][p]/A[p][p]
            if f:
                for j in range(p, n): A[i][j] -= f*A[p][j]
    ok = min(piv) > 0; good &= ok; print('block %4s size %2d positive definite: %s (least pivot %.1e)' % (B, n, ok, min(piv)))
print('CERTIFICATE HOLDS: action >= %s = %.4f at kappa = %s for every finite set of points; words %s; share %.2f%%' % (V, V, k, F(16, 5)+F(144, 5)*k, 100*V/(F(16, 5)+F(144, 5)*k)) if good else 'FAILED')
if len(sys.argv) > 2:   # ---- 3. independent floating test: blocks = weighted bounds, and weighted bounds <= L at random pairs
    import numpy as np; exec(open(sys.argv[2]).read())
