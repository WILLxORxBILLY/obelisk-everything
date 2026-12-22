"""last-look wording review, tracker #226: is the probe's complex pair robust to the
finite-difference step, and to which eigenvalue does it belong? Floats; reviewer's scratch."""
import sys, numpy as np
sys.path.insert(0, '../../VERIFICATION')
import probe_reply_tables as pr
from check_landscape import setup

def jac(f, x, h):
    m = len(x); J = np.zeros((m, m))
    for c in range(m):
        d = np.zeros(m); d[c] = h
        J[:, c] = (f(x + d) - f(x - d)) / (2 * h)
    return J

rng = np.random.default_rng(5)
g, k, l = 6.0, 2.0, 0.3
for n in (3, 4):
    S = setup(n, 'two'); P = S['P']
    tabs = [('landing', S['K']), ('shadow', setup(n, 'band_even')['K']),
            ('random', np.random.default_rng(100 + n).random((P, n)) + 0.05)]
    for name, L in tabs:
        x, res, J0 = pr.rest_and_slopes(S, L, g, k, l)
        f = lambda y: pr.field(S, L, y[:P], y[P:], g, k, l, np.ones(P))
        out = []
        for h in (1e-4, 1e-6, 1e-7):
            J = jac(f, x, h)
            worst, wev = 0.0, None
            for _ in range(3000):
                tau = 10 ** rng.uniform(-2, 2, P)
                D = np.concatenate([tau, np.ones(n)])
                ev = np.linalg.eigvals(D[:, None] * J)
                r = np.abs(ev.imag) / np.abs(ev)
                i = int(np.argmax(r))
                if r[i] > worst:
                    worst, wev = float(r[i]), ev[i]
            out.append(f"h={h:.0e}: max imag/|ev| {worst:.2e} at ev {wev}")
        print(n, name, '; '.join(out))
