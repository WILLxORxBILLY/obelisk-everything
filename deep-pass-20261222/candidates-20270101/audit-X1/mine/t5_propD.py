import numpy as np
from scipy.linalg import expm
from fermi import ratio_thmA
rng = np.random.default_rng(99)
def rand_contraction(N, rng):
    # different parametrization: random matrix scaled to norm < 1 then antisymmetrized-and-rescaled
    A = rng.normal(size=(N,N)); A = A - A.T; s = np.linalg.norm(A, 2)
    return A / s * rng.uniform(0.2, 1.0)
worst_rel = {}; odd_check = 0
for mA, mB in [(1,1),(2,1),(1,2),(2,2),(3,2),(3,3)]:
    N = 2*(mA+mB)
    for k in range(60):
        G = rand_contraction(N, rng); Ym = G[:2*mA, 2*mA:]
        for t in (1e-1, 3e-2, 1e-2, 3e-3):
            gm = -0.5*np.log(ratio_thmA(t*G, mA, mB)); pred = 0.5*t*t*np.sum(Ym**2)
            worst_rel[t] = max(worst_rel.get(t,0), abs(gm-pred)/pred)
        # parity in t: GM2(tG) vs GM2(-tG)
        odd_check = max(odd_check, abs(np.log(ratio_thmA(0.3*G, mA, mB)) - np.log(ratio_thmA(-0.3*G, mA, mB))))
for t in sorted(worst_rel): print('t=%.0e  max relative error of (t^2/2)||Y||_F^2: %.2e' % (t, worst_rel[t]))
print('max |log R(tG) - log R(-tG)| at t=0.3: %.2e' % odd_check)
