"""The share map written in its own readings. For a probe a, the reading bias r(a) = sum_v p(v) (-1)^B(a, v) (the
probe reads 1 with share (1 - r(a))/2). Each generation is the sum of two independent draws given that they are other
(the share map), so with chi_a(v) = (-1)^B(a, v):
   r'(a) = [ r(a)^2 - W(a) ] / [ 1 - W(0) ],   W(a) = sum_b p(b) (-1)^B(a, b) r(a + b),
because chi_a(u) chi_a(v) (-1)^B(u, v) summed over v against p is r(a + u), and the denominator 1 - W(0) is twice the
chance that two draws are other. So every probe's next reading is fixed by the present readings and shares. Checked
against the share map on the full family at ranks 2, 4, 6 for random shares. (A first derivation dropped the factor
(-1)^B(a, b) in W and failed this check.) Own code, Python 3, numpy."""
import numpy as np
def Bk(k): return lambda u, v: sum(((u >> 2 * i) & 1) * ((v >> 2 * i + 1) & 1) + ((u >> 2 * i + 1) & 1) * ((v >> 2 * i) & 1) for i in range(k)) & 1
rng = np.random.default_rng(1); worst = 0.0
for k in (1, 2, 3):
    B = Bk(k); Vn = 4 ** k; Bm = np.array([[B(u, v) for v in range(Vn)] for u in range(Vn)]); chi = (-1.0) ** Bm
    for t in range(50):
        p = np.r_[0, rng.dirichlet(np.ones(Vn - 1) * rng.choice([0.3, 1, 4]))]
        q = np.zeros(Vn)
        for u in range(1, Vn):
            for v in range(1, Vn):
                if Bm[u, v]: q[u ^ v] += p[u] * p[v]
        q /= q.sum()
        r = chi @ p; rq = chi @ q
        W = np.array([sum(p[b] * chi[a, b] * r[a ^ b] for b in range(Vn)) for a in range(Vn)])
        pred = (r ** 2 - W) / (1 - W[0])
        worst = max(worst, abs(pred - rq).max())
print('largest error of the reading law, ranks 2, 4, 6, 150 random shares: %.2e' % worst)
print(('PASS' if worst < 1e-10 else 'FAIL') + ' the share map is exactly a law of readings: r\'(a) = [r(a)^2 - W(a)] / [1 - W(0)], W(a) = sum_b p(b) (-1)^B(a,b) r(a+b)')
