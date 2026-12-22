"""W4 check 2. Self-exciting kernels and finite speed.
Mean response of a linear spatiotemporal Hawkes process to one event at (0,0):
R = sum_{k>=1} n^k K^{*k}, K a space-time kernel on a lattice (x integer, t integer >= 1).
(a) If K is supported in the cone |x| <= c t, so is R (cones are closed under addition).
(b) With a Gaussian spatial kernel there is leakage beyond every cone after one step.
(c) Subcritical, compact kernel: the peak of R(x, .) arrives at a time growing linearly in x.
Standard library only."""
import math
X, Tm = 40, 110
def conv(A, B):
    C = {}
    for (x1, t1), v1 in A.items():
        for (x2, t2), v2 in B.items():
            t = t1+t2
            if t > Tm or abs(x1+x2) > X: continue
            C[(x1+x2, t)] = C.get((x1+x2, t), 0.0) + v1*v2
    return C
def response(K, n, kmax=60):
    R, P = {}, {(0, 0): 1.0}
    for k in range(1, kmax+1):
        P = conv(P, K); P = {key: v*n for key, v in P.items() if v*n > 1e-300}
        if not P: break
        for key, v in P.items(): R[key] = R.get(key, 0.0) + v
    return R
# compact kernel: delay 1 or 2, jump -1..1 (cone speed c = 1 per unit time)
Kc = {}
for t, g in ((1, .6), (2, .4)):
    for x, h in ((-1, .25), (0, .5), (1, .25)): Kc[(x, t)] = g*h
Rc = response(Kc, 0.8, kmax=110)
viol = [(x, t) for (x, t), v in Rc.items() if abs(x) > t and v > 0]
print("(a) compact kernel, n=0.8: cells with mass outside |x|<=t:", len(viol))
# Gaussian spatial kernel, delay 1
sig = 1.0
Kg = {(x, 1): math.exp(-x*x/(2*sig*sig)) for x in range(-X, X+1)}
Z = sum(Kg.values()); Kg = {k: v/Z for k, v in Kg.items()}
Rg = response(Kg, 0.8, kmax=3)
for c in (1, 5, 20):
    out = sum(v for (x, t), v in Rg.items() if t == 1 and abs(x) > c*t)
    print("(b) Gaussian kernel: mass at t=1 beyond |x|>%2d t : %.3e" % (c, out))
# (c) peak arrival time vs distance, subcritical compact kernel
for x in (2, 5, 10, 15, 20, 25, 30):
    col = [(Rc.get((x, t), 0.0), t) for t in range(1, Tm+1)]
    v, tp = max(col)
    print("(c) x=%2d  peak time=%2d  peak height=%.3e  x/t=%.2f" % (x, tp, v, x/tp))
