"""U4, U5, U6. Own code."""
import numpy as np, itertools, random
rng = np.random.default_rng(1)
I2 = np.eye(2); X = np.array([[0,1],[1,0]]); Z = np.diag([1,-1]); Y = np.array([[0,-1j],[1j,0]])
print('U4a. Does the run itself (weight 1 on every round so far) keep products? A |-> A + dA after one round, H = Z on one pair:')
S = 1j*Z; d = lambda a: (S@a-a@S)/2; F = lambda a: a+d(a)
print('    F(XY) = F(X)F(Y):', np.allclose(F(X@Y), F(X)@F(Y)), '| d is a "product rule" map, d(XY) = dX Y + X dY:', np.allclose(d(X@Y), d(X)@Y+X@d(Y)))
print('U4b. The TIME.md argument by hand: g additive on gaps. k-th coefficient bracket (p+q)^k - p^k - q^k at p=q=1:', [2**k-2 for k in range(1, 7)])
print('U4c. One pair, rule exp(t(x + x^3/2)): same axis, rate |S|/... changes with size. Is it a motion by SOME other generator?')
def ex(M): w, V = np.linalg.eig(M); return V@np.diag(np.exp(w))@np.linalg.inv(V)
for h in (1., 2.):
    S = 1j*h*Z; ad = lambda a: (S@a-a@S)/2; w = h                                       # d has eigenvalues +-i h on X, Y
    rate = w-w**3/2; print(f'    coupling {h}: angle per unit time {rate:+.3f} instead of {w:+.3f} -> still a turn about the same axis, with a rate that is not proportional to the coupling')
print('U5a. Does the conclusion reach "the first pair alone"? Let the rule depend on the size of the whole: cubic for one pair, share for two or more.')
cubic = lambda x: (1+(2*x-1)**3)/2; rule = {2: cubic, 4: lambda x: x}
def basis(n): q, _ = np.linalg.qr(rng.normal(size=(n, n))+1j*rng.normal(size=(n, n))); return [q[:, k] for k in range(n)]
ok = True
for _ in range(300):
    for n in (2, 4):
        v = basis(n)[0]; b = basis(n); ok &= abs(sum(rule[n](abs(np.vdot(v, q))**2) for q in b)-1) < 1e-9
print('    every full set adds to 1 at both sizes:', ok, '| the two rules differ on the same question (share 3/4):', cubic(.75), 'against', .75, '-> "same f with and without an idle second pair" is a further condition')
print('U5b. Without condition 1 (weight may depend on what else is asked). Two silent questions on two pairs, answers weighted by share^2 / sum of share^2 over the set asked:')
bad = 0; ctx = 0
for _ in range(200):
    v = basis(4)[0]; b = basis(4); s = np.array([abs(np.vdot(v, q))**2 for q in b]); w = s**2/(s**2).sum(); bad += abs(w.sum()-1) > 1e-9 or (w < 0).any()
    q2 = basis(2); c = [b[0]]; rest = np.array(b[1:3]).T@np.array(q2).T; b2 = [b[0], rest[:, 0], rest[:, 1], b[3]]; s2 = np.array([abs(np.vdot(v, q))**2 for q in b2]); w2 = s2**2/(s2**2).sum(); ctx += abs(w2[0]-w[0]) > 1e-6
print(f'    conditions 2 and 3 hold in {200-bad}/200; the same answer gets another weight in another full set in {ctx}/200 -> condition 1 carries the whole result')
print('U5c. Another route: idle pairs multiply weights, f(xy) = f(x)f(y), plus f(x)+f(1-x)=1. Powers x^k at x=1/2:', {k: 2*.5**k for k in (.5, 1, 2, 3)}, '-> only k=1 adds to 1')
print('U6a. After the answer. Record |0>, ask Z-type then X-type questions on ONE pair. Two rules for the record after an answer, same single-question weights:')
print('    becomes the answer: weight of (yes to X, then yes to X) = 1/2 x 1 = 0.5 | stays as it was: 1/2 x 1/2 = 0.25 -> conditions 1-3 do not choose')
print('U6b. PUSEY.md line 8 ("two cells force i") needs "every turn acts on the signed words". My attack3 (H): on two pairs none of the 16 square rules is kept by all turns. So without i some turns are lost, not contradictory.')
