# Additivity of the ordinary party-grouped contraction under the fermionic product of two three-party factors
import numpy as np
from fermi import gaussian_ground, Z_explicit, purities
from t2_noncontig import fermionic_permute
rng = np.random.default_rng(1234)
def gm2_state(psi, m):
    dA, dB, dC = (2**k for k in m); Zx = np.real(Z_explicit(psi, dA, dB, dC)); E = purities(psi, dA, dB, dC)
    return -0.5*np.log(Zx/(E[0]*E[1]*E[2]))
def rand_parity_state(M, parity):
    v = rng.normal(size=2**M) + 1j*rng.normal(size=2**M)
    for x in range(2**M):
        if bin(x).count('1') % 2 != parity: v[x] = 0
    return v/np.linalg.norm(v)
def fermionic_product(psi1, m1, psi2, m2):
    # qubit tensor product = f1 f2 |0> in JW order (A1,B1,C1,A2,B2,C2); reorder fermionically to (A1,A2,B1,B2,C1,C2)
    psi = np.kron(psi1, psi2); M = sum(m1) + sum(m2)
    old = []  # old position -> (party, factor, index)
    for f, m in ((0, m1), (1, m2)):
        for p in range(3):
            for i in range(m[p]): old.append((p, f, i))
    neworder = sorted(range(M), key=lambda j: old[j])   # party-major, then factor, then index
    newpos = {j: k for k, j in enumerate(neworder)}
    return fermionic_permute(psi, M, newpos), tuple(m1[p]+m2[p] for p in range(3))
worst = {}
for label, gen1, m1, gen2, m2 in [
    ('Gaussian(1,1,1) x Gaussian(1,1,1)', 'g', (1,1,1), 'g', (1,1,1)),
    ('Gaussian(2,1,1) x Gaussian(1,1,1)', 'g', (2,1,1), 'g', (1,1,1)),
    ('nonGaussian(2,1,1) x Gaussian(1,1,1)', 'n', (2,1,1), 'g', (1,1,1)),
    ('nonGaussian(2,1,1) x nonGaussian(1,2,1)', 'n', (2,1,1), 'n', (1,2,1))]:
    w = 0
    for t in range(24):
        p1, p2 = t % 2, (t // 2) % 2
        s1 = gaussian_ground(sum(m1), rng, parity=p1) if gen1 == 'g' else rand_parity_state(sum(m1), p1)
        s2 = gaussian_ground(sum(m2), rng, parity=p2) if gen2 == 'g' else rand_parity_state(sum(m2), p2)
        prod, m = fermionic_product(s1, m1, s2, m2)
        w = max(w, abs(gm2_state(prod, m) - gm2_state(s1, m1) - gm2_state(s2, m2)))
    worst[label] = w
    print('%-42s max |GM2(product) - GM2(f1) - GM2(f2)| over 24 (all parity pairs) = %.2e' % (label, w), flush=True)
