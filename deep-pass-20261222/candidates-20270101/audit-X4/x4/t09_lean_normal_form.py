"""X4 t09: what paper 03's GeneralBounds.lean theorems general_11MC_nonnegative / general_11MC_sharp_bounds
say about 4x4 contractions (own code; Lean not built).
Lean statement (scalar): a, b, s1, s2 real, -1 <= a, b <= 1,
  Pc = 1 - a^2 - b^2 - (s1^2 + s2^2) + (a b - s1 s2)^2 >= 0,  Tc = a^2 + b^2 + s1^2 + s2^2 <= 2
  =>  Num := W^2 + (s1^2 - s2^2)^2 <= Den := (1 + a^2)(1 + b^2)(W + p)   [and 81 Den <= 125 Num]
  with W = 1 + a^2 + b^2 + (a b - s1 s2)^2, p = s1^2 + s2^2.
Checks: (1) for H = [[aJ, diag(s1,s2)], [-diag(s1,s2), bJ]], R(H) = Num/Den; (2) the hypotheses are exactly
||H|| <= 1; (3) every 4x4 antisymmetric contraction maps to this form by local O(2) x O(2) with the same R;
(4) MinOneReduction.lean's two identities (Num, Den in terms of l1, l2, j, b); (5) an independent search of
81/125 <= R <= 1 over the four parameters, including the boundary of the feasible set."""
import numpy as np
from scipy.optimize import minimize
from x4lib import ratio, opnorm, J2, contraction_spectral, rand_orth

rng = np.random.default_rng(9909)


def H_of(a, b, s1, s2):
    D = np.diag([s1, s2])
    return np.block([[a * J2, D], [-D, b * J2]])


def lean_terms(a, b, s1, s2):
    p = s1 ** 2 + s2 ** 2; q = s1 * s2
    W = 1 + a ** 2 + b ** 2 + (a * b - q) ** 2
    Num = W ** 2 + (s1 ** 2 - s2 ** 2) ** 2
    Den = (1 + a ** 2) * (1 + b ** 2) * (W + p)
    Pc = 1 - a ** 2 - b ** 2 - p + (a * b - q) ** 2
    Tc = a ** 2 + b ** 2 + p
    return Num, Den, Pc, Tc


# (1), (2)
e1 = 0.0; mism = 0; n = 0
for _ in range(200000):
    a, b = rng.uniform(-1.2, 1.2, size=2); s1, s2 = rng.uniform(-1.2, 1.2, size=2)
    H = H_of(a, b, s1, s2)
    Num, Den, Pc, Tc = lean_terms(a, b, s1, s2)
    contr = opnorm(H) <= 1
    hyp = (abs(a) <= 1) and (abs(b) <= 1) and Pc >= 0 and Tc <= 2
    if abs(opnorm(H) - 1) > 1e-9:
        mism += (contr != hyp)
    if contr:
        n += 1
        e1 = max(e1, abs(ratio(H, 1) - Num / Den) / (Num / Den))
print(f'(1) R(H) = Num/Den on {n} contractions in normal form: max rel diff {e1:.1e}')
print(f'(2) Lean hypotheses <=> ||H|| <= 1: {mism} mismatches in 200000 samples (away from ||H|| = 1)')

# (3) arbitrary 4x4 contraction -> normal form
e3 = 0.0
for _ in range(20000):
    G = contraction_spectral(1, 1, rng)
    X, Y, W = G[:2, :2], G[:2, 2:], G[2:, 2:]
    U, s, Vt = np.linalg.svd(Y)
    OA, OB = U.T, Vt            # OA Y OB^T = diag(s)
    Gn = np.block([[OA, np.zeros((2, 2))], [np.zeros((2, 2)), OB]]) @ G @ \
        np.block([[OA, np.zeros((2, 2))], [np.zeros((2, 2)), OB]]).T
    a, b = Gn[0, 1], Gn[2, 3]
    assert np.allclose(Gn, H_of(a, b, s[0], s[1]), atol=1e-12)
    Num, Den, Pc, Tc = lean_terms(a, b, s[0], s[1])
    e3 = max(e3, abs(ratio(G, 1) - Num / Den) / (Num / Den))
print(f'(3) 20000 random 4x4 contractions: SVD + local O(2) x O(2) gives the normal form; R = Num/Den to {e3:.1e}'
      f' (sign of a or b flips when det O = -1; allowed by the Lean hypotheses)')

# (4) MinOneReduction identities
e4 = 0.0
for _ in range(20000):
    l1, l2 = rng.uniform(0.01, 1, size=2); j = rng.uniform(-1, 1) * np.sqrt(l1 * l2) * 0.999; b = rng.uniform(-1, 1)
    aeq = -j / np.sqrt(l1 * l2); s1 = np.sqrt((1 + aeq ** 2) * l1); s2 = np.sqrt((1 + aeq ** 2) * l2)
    Num, Den, Pc, Tc = lean_terms(aeq, b, s1, s2)
    c = b + j
    r1 = (1 + aeq ** 2) ** 2 * ((1 + l1 ** 2) * (1 + l2 ** 2) + 2 * c ** 2 * (1 + l1 * l2) + c ** 4)
    r2 = (1 + aeq ** 2) ** 2 * ((1 + b ** 2) * ((1 + l1) * (1 + l2) + c ** 2))
    Yp = np.diag([l1, l2]) + c * J2     # paper's Schur block Gamma_BB + K (K = S + jJ in the eigenbasis of S)
    d1 = np.linalg.det(np.eye(2) + Yp.T @ Yp); d2 = (1 + b ** 2) * np.linalg.det(np.eye(2) + Yp)
    e4 = max(e4, abs(Num - r1) / r1, abs(Den - r2) / r2, abs(r1 / (1 + aeq ** 2) ** 2 - d1) / d1,
             abs(r2 / (1 + aeq ** 2) ** 2 - d2) / d2)
print(f'(4) MinOneReduction identities: Num = (1+a^2)^2 det(I + Yp^T Yp), Den = (1+a^2)^2 (1+b^2) det(I + Yp): {e4:.1e}')


# (5) independent search of 81/125 <= R <= 1 in the four parameters, feasible set incl. boundary
def feasible_point(z):
    """map R^4 -> a point of the closed feasible set: H = O diag(mu1 J, mu2 J) O^T normal-formed."""
    a, b, s1, s2 = z
    H = H_of(a, b, s1, s2)
    nrm = opnorm(H)
    if nrm > 1:
        H = H / nrm
    return H


def Rz(z):
    return ratio(feasible_point(z), 1)


lo = np.inf; hi = -np.inf
for _ in range(100000):
    z = rng.normal(size=4) * rng.choice([0.5, 1, 3])
    r = Rz(z); lo = min(lo, r); hi = max(hi, r)
best_hi = hi; best_lo = lo
for _ in range(200):
    z0 = rng.normal(size=4)
    r1 = minimize(lambda z: -Rz(z), z0, method='Nelder-Mead', options={'xatol': 1e-12, 'fatol': 1e-15, 'maxiter': 4000})
    r2 = minimize(Rz, z0, method='Nelder-Mead', options={'xatol': 1e-12, 'fatol': 1e-15, 'maxiter': 4000})
    best_hi = max(best_hi, -r1.fun); best_lo = min(best_lo, r2.fun)
print(f'(5) R over the closed feasible set (norm-clipped normal forms): sampled [{lo:.9f}, {hi:.12f}]; '
      f'after 200 ascents/descents [{best_lo:.12f}, {best_hi:.15f}]; 81/125 = {81/125:.12f}; '
      f'GM2 range [{-0.5*np.log(best_hi):.2e}, {-0.5*np.log(best_lo):.9f}], 0.5 ln(125/81) = {0.5*np.log(125/81):.9f}')
