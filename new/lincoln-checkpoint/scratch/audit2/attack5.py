"""U2 with my own run, and the condition TIME.md does not need."""
import sys; sys.path.insert(0, "/tmp/claude-0/s/717049487620/scratchpad/audit2")
from indep import *
from math import factorial
import itertools
d = lambda S, a: (S@a-a@S)/2
def part(R, n): return [total((w, k) for (w, a), k in x.items() if a == n) for x in R]
ok = True; wh = True
for tr in range(30):
    r = rnd.choice((1, 2, 2, 3)); W = rule('ilift', r)[1:]; H = [(rnd.choice([-2, -1, 1, 2]), m) for m in rnd.sample(W, min(3, len(W)))]; A = rnd.choice(W); st = []
    for h, m in H: st += [(reg(np.sign(h)*m), 'H')]*abs(h)
    R = count_run(st+[(reg(A), 'A'), (reg(-A), 'B')], 4); S = sum(h*m for h, m in H); T = part(R, 'A'); t = A.copy(); s = A.copy()
    wh &= all(eq(total((w, k) for (w, a), k in x.items()), S) for x in R)
    for n in range(4): t = d(S, t); s = s+t; ok &= eq(T[n+1], s)
print('U2 on my own run, 30 random whole-number systems, 1 to 3 pairs, 4 rounds: total is iH', wh, '| probe total = A + dA + ... + d^nA:', ok)
Wq = rule('ilift', 1); iX, iY, iZ = Wq[1], Wq[2], Wq[3]
R = count_run([(reg(iZ), 'H'), (reg(iX), 'A'), (reg(-iX), 'B')], 4); T = part(R, 'A')
print('Smallest case, H = Z, probe X. Size of the probe total after rounds 0..4:', [round(float(np.linalg.norm(x)/np.linalg.norm(iX)), 3) for x in T], '| a real evolution keeps it at 1')
# TIME.md condition 3 alone, without "no moment is special": a_n = c(t)^n/n! with a crooked clock c(t) = t^2
from numpy.linalg import eig, inv
P = [np.eye(2), X, Y, Z]; rng = np.random.default_rng(3); S = 1j*sum(float(rng.integers(-2, 3))*kron([P[i], P[j]]) for i in range(4) for j in range(4) if i+j)/4
def E(c, a): out = a.copy(); q = a.copy(); 
def E(c, a):
    out = a.copy(); q = a.copy()
    for n in range(1, 60): q = d(S, q)*c/n; out = out+q
    return out
A, Bm = [rng.normal(size=(4, 4))+0j for _ in range(2)]; c = lambda t: t*t
print('Crooked clock c(t) = t^2 on two pairs: products survive', np.allclose(E(c(.7), A@Bm), E(c(.7), A)@E(c(.7), Bm)), '| no moment special', np.allclose(E(c(.3), E(c(.4), A)), E(c(.7), A)), '-> condition 3 alone fixes the shape c^n/n!; condition 2 only straightens the clock')
