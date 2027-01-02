"""Sign rules on two and three pairs; U2 and U4 to U6. Own code (uses my indep.py)."""
import sys; sys.path.insert(0, "/tmp/claude-0/s/717049487620/scratchpad/audit2")
from indep import *
from math import factorial, sqrt, pi
def expm(M):
    w, V = np.linalg.eig(M); return V@np.diag(np.exp(w))@np.linalg.inv(V)
print('H. IS "EVERY WORD SQUARES TO -1" A SIGN RULE FOR WORDS, AND IS IT STEP 28 ON TWO PAIRS?')
for r in (1, 2, 3):
    V = list(itertools.product((0, 1), repeat=2*r)); B = lambda u, v: sum(u[2*i]*v[2*i+1]+u[2*i+1]*v[2*i] for i in range(r)) % 2; add = lambda u, v: tuple(a ^ b for a, b in zip(u, v))
    refs = []
    if r < 3:
        for vals in itertools.product((0, 1), repeat=2*r):                # refinement fixed by its value on a basis
            q = {}
            for v in V:
                s = sum(vals[i]*v[i] for i in range(2*r)) + sum(v[2*i]*v[2*i+1] for i in range(r)); q[v] = s % 2
            assert all(q[add(u, v)] == (q[u]+q[v]+B(u, v)) % 2 for u in V for v in V); refs.append(q)
        nz = [v for v in V if any(v)]; T = lambda a, x: add(x, a) if B(a, x) else x
        allminus = sum(all(q[v] == 1 for v in nz) for q in refs)
        keepall = sum(all(q[T(a, v)] == q[v] for a in nz for v in V) for q in refs)
        # "no preferred axis": no nonzero word fixed by every comparison-keeping map that keeps q. Turns by a with q(a)=1 keep q; enough to move words, test with them plus products
        def nopref(q):
            gens = [a for a in nz if q[a] == 1]; orb = lambda x: {T(a, x) for a in gens}
            return all(orb(x) != {x} for x in nz) if gens else False
        print(f'   {r} pair(s): square rules that fit associative words: {len(refs)}; with every word squaring to -1: {allminus}; passing "no preferred axis": {sum(map(nopref, refs))}; kept by all turns: {keepall}')
print('   number of words squaring to -1:', {f'{nm} {r}': sum(np.array_equal(m@m, -np.eye(2**r)) for m in rule(nm, r)) for nm in ('real', 'quat', 'ilift') for r in (1, 2, 3)}, 'of 3, 15, 63')
ok = True
for r in (1, 2, 3):
    W = rule('ilift', r)[1:]; ks = {key(s*m) for m in W for s in (1, -1)}
    for a in W:
        for b in W:
            p = a@b
            if np.array_equal(p, -(b@a)): ok &= key(p) in ks
            elif not np.array_equal(a, b): ok &= key(p) not in ks
print('   i-words: the product of two OTHER words is again +- an i-word, and the product of two different SILENT words never is:', ok)
iXI, iIX, iXX = (1j*np.kron(X, I2), 1j*np.kron(I2, X), 1j*np.kron(X, X)); print('   iXX times the inverse of (iX1)(i1X) is the number', (iXX@np.linalg.inv(iXI@iIX))[0, 0], '(times identity:', np.array_equal(iXX@np.linalg.inv(iXI@iIX), -1j*np.eye(4)), ') -> on two pairs the rule contains i')
print('I. M4 AND U2 ON TWO PAIRS UNDER THE PER-PAIR QUATERNION RULE. Start: ii, and a probe j1 with its opposite')
a = np.kron(1j*X, 1j*X); p = np.kron(1j*Z, I2); st = [(reg(a), 0), (reg(p), 1), (reg(-p), 2)]
R = count_run(st, 4); T = [total((w, k) for (w, n), k in x.items() if n == 1) for x in R]; D = [T[i+1]-T[i] for i in range(4)]
print('   two rounds later, new =', '+same' if eq(D[2], D[0]) else '-same' if eq(D[2], -D[0]) else 'other', '| S^2 = +1:', eq(a@a, np.eye(4)), '| exp(tS/2) keeps size (t=1):', np.allclose(expm(a/2)@expm(a/2).conj().T, np.eye(4)))
print('J. M5 WITH REAL SIGNS, own start {is, isn\'t}:')
for nm, A, Bm in (('real', X, Z), ('quat', 1j*X, 1j*Z)):
    S = A+Bm
    for t in (1., 4.):
        ser = sum(t**n/factorial(n)*np.linalg.matrix_power(np.eye(1), 1)[0, 0]*x for n, x in enumerate(__import__('itertools').accumulate(range(60), lambda d, _: (S@d-d@S)/2, initial=A)))
        U = expm(t*S/2); print(f'   {nm} t={t}: weights t^n/n! give exp(tS/2) A exp(-tS/2): {np.allclose(ser, U@A@np.linalg.inv(U))} | U keeps size: {np.allclose(U@U.conj().T, np.eye(2))} | size of the part {np.linalg.norm(ser)/np.linalg.norm(A):.3f}')
print('K. OTHER WAYS TO GET A CONTINUOUS MOTION FROM THE SAME RULE. Quaternion own start, t = 1.3')
S = 1j*X+1j*Z; A = 1j*X; ad = lambda d: (S@d-d@S)/2; t = 1.3; U = expm(t*S/2); ex = U@A@np.linalg.inv(U)
x = A.copy(); n = 200000; h = t/n                                     # every pair performed again and again at rate 1: x' = half(S, x), S fixed
for _ in range(2000): pass
M = np.array([ad(e).flatten() for e in (1j*X, 1j*Z, 1j*Y)]); y = A.copy()
for _ in range(4000): k1 = ad(y); k2 = ad(y+k1*t/8000); y = y+k2*t/4000
print('   "every pair performed at a constant rate for ever" gives the same evolution with no weights:', np.allclose(y, ex, atol=1e-5))
for r_ in (0.5, 0.9): print(f'   equal weight t^n on round n, t={r_}: size {np.linalg.norm(sum(r_**k*x for k, x in enumerate(itertools.accumulate(range(400), lambda d, _: ad(d), initial=A)))) / np.linalg.norm(A):.3f}' if r_*sqrt(2) < 1 else f'   equal weight t^n on round n, t={r_}: does not converge (each round is sqrt 2 larger)')
print('L. U3, smallest cases. Same whole, other part / same part, other whole / same counts without signs')
W2 = {n: reg(m) for n, m in zip('1xzy', rule('quat', 1))}; N = lambda k: reg(-MAT[k])
def D0(st): R = count_run(st, 1); T = [total((w, k) for (w, n), k in x.items() if n == 0) for x in R]; return T[1]-T[0]
print('   {x*, z} vs {x, z*}:', not eq(D0([(W2['x'], 0), (W2['z'], 1)]), D0([(W2['x'], 1), (W2['z'], 0)])), '| {x*} vs {x*, z}:', not eq(D0([(W2['x'], 0), (W2['z'], 1)]), D0([(W2['x'], 0)])*1.0), '| {x*, z} vs {x*, -z}:', not eq(D0([(W2['x'], 0), (W2['z'], 1)]), D0([(W2['x'], 0), (N(W2['z']), 1)])))
