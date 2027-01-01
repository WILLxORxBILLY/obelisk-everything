"""Extras (own code):
 E1  equal-weight dimer = H(x)H(x)H |GHZ>, a stabilizer state; its Majorana pairing (3-site Kitaev ring).
 E2  one-line proof of party-reordering (Koszul) invariance: on a fixed-parity sector the block-swap sign
     (-1)^{P_A P_B} equals i^{P_A} i^{P_B} i^{-(P_C xor p)}, a product of local phases (checked exhaustively
     for all parity bits, and as an operator identity on (2,1,1)).
 E3  manuscript Sec. 3.3 side formula for Gam_AA = Gam_BB = 0 (ratio = prod (1+s^4)/(1+s^2)); and the true
     minimum of the per-factor bound (GeneralBounds.lean states 9/11; the sharp value is 2*sqrt2-2).
 E4  finite covers(S,T) run for the section-4.1 reading: cases = (1,1,1) states with local parities on a
     grid of step 1/4, both sectors; S = purities (E_A,E_B,E_C); T = Z.  Least colliding pair (declared order),
     then the one-bit repair sign(eps*a*b*c) and a re-test.
Run: python3 check_extras.py | tee check_extras.log"""
import sys, os, json, math, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
import numpy as np
import sympy as sp
from fm_core import majoranas, covariance, gm2_np, thm1_schur_ratio, random_gaussian, gaussian_state_from_cov, rhoAB_np, z2_np, purities_np

out = {}
# ---------------------------------------------------------------- E1
H = sp.Matrix([[1, 1], [1, -1]]) / sp.sqrt(2)
H3 = sp.kronecker_product(sp.kronecker_product(H, H), H)
ghz = sp.Matrix([1, 0, 0, 0, 0, 0, 0, 1]) / sp.sqrt(2)
dimer = sp.simplify(H3 * ghz)
print("E1  H^{(x)3}|GHZ> =", list(dimer.T), " (equal weight on |000>,|011>,|101>,|110>)")
ok = dimer == sp.Matrix([1, 0, 0, 1, 0, 1, 1, 0]) / 2
X = sp.Matrix([[0, 1], [1, 0]]); Z = sp.diag(1, -1); I2 = sp.eye(2)
def k3(a, b, c): return sp.kronecker_product(sp.kronecker_product(a, b), c)
stabs = {'ZZZ (global parity)': k3(Z, Z, Z), 'XXI': k3(X, X, I2), 'IXX': k3(I2, X, X)}
st_ok = all(sp.simplify(S_ * dimer - dimer) == sp.zeros(8, 1) for S_ in stabs.values())
print(f"    equals (1/2)(|000>+|011>+|101>+|110>): {ok}; stabilised by ZZZ, XXI, IXX: {st_ok}  -> stabilizer state")
gam = majoranas(3)
G = covariance(np.array(dimer, dtype=complex).reshape(-1), gam)
pairs = [(i, j, round(G[i, j], 6)) for i in range(6) for j in range(i + 1, 6) if abs(G[i, j]) > 1e-9]
print("    Majorana covariance nonzero pairs (0-based, gamma_2j=Z..X_j, gamma_2j+1=Z..Y_j):", pairs,
      "-> dimers (1,2),(3,4),(0,5): a closed 3-site Kitaev ring")
out['E1'] = dict(hadamard_ghz=bool(ok), stabilizer=bool(st_ok), pairs=[(i, j, float(v)) for i, j, v in pairs])

# ---------------------------------------------------------------- E2
allb = all(((-1) ** (x * y)) == (1j ** x) * (1j ** y) * (1j ** (-((x ^ y)))) for x in (0, 1) for y in (0, 1))
print(f"E2  (-1)^(xy) == i^x i^y i^-(x xor y) for all bits: {allb}; on parity-p states x xor y = P_C xor p,")
print("    so the A<->B block-reordering sign is the LOCAL diagonal unitary i^{P_A} (x) i^{P_B} (x) i^{-(P_C xor p)}.")
# operator check on (2,1,1): the reordering sign as a diagonal matrix vs the product of local phases, restricted to parity p
M = 4
for p in (0, 1):
    worst = 0
    for idx in range(2 ** M):
        bits = [(idx >> (M - 1 - m)) & 1 for m in range(M)]
        if sum(bits) % 2 != p: continue
        PA, PB, PC = (bits[0] + bits[1]) % 2, bits[2], bits[3]
        sign = (-1) ** (PA * PB)       # Koszul sign for moving block B (1 mode) past block A (2 modes)
        loc = (1j ** PA) * (1j ** PB) * (1j ** (-(PC ^ p)))
        worst = max(worst, abs(sign - loc))
    print(f"    (2,1,1), parity {p}: max |Koszul sign - local phase product| over the sector = {worst}")
out['E2'] = bool(allb)

# ---------------------------------------------------------------- E3
rng = np.random.default_rng(3)
s = sp.symbols('s', nonnegative=True)
f = (1 + s ** 4) / (1 + s ** 2)
crit = [x for x in sp.solve(sp.diff(f, s), s) if x.is_real and 0 < x < 1]
fmin = sp.nsimplify(sp.simplify(f.subs(s, crit[0])))
print(f"E3  per-factor (1+s^4)/(1+s^2) on [0,1]: minimum {fmin} = {float(fmin):.6f} at s^2 = sqrt2-1 "
      f"(GeneralBounds.lean states the non-sharp 9/11 = {9/11:.6f})")
# Sec. 3.3 formula test: Gaussian states with Gam_AA = Gam_BB = 0 on (1,1,M_C): build from a purified contraction
def test_sec33(MA, MB, MC, trials=20):
    worst = 0.0; gm = majoranas(MA + MB + MC); n = 2 * (MA + MB + MC)
    done = 0
    while done < trials:
        Gm = random_gaussian(MA, MB, MC, rng, +1)
        # project to Gam_AA = Gam_BB = 0 by choosing states with maximally mixed A and B: rotate until blocks vanish is
        # not generic, so instead construct directly: H_AB = [[0,S],[-S^T,0]] with ||S||<=1, purify onto C.
        nA, nB = 2 * MA, 2 * MB
        S_ = rng.normal(size=(nA, nB)); S_ = S_ / (np.linalg.norm(S_, 2) * rng.uniform(1.0, 1.6))
        Hab = np.block([[np.zeros((nA, nA)), S_], [-S_.T, np.zeros((nB, nB))]])
        # purification: Gam = [[Hab, Q],[-Q^T, Hcc]] with Q = sqrt(I + Hab Hab) ... use standard dilation
        from scipy.linalg import sqrtm
        m = nA + nB
        if 2 * (MC) < m: return None
        R = np.real(sqrtm(np.eye(m) + Hab @ Hab))   # I - Hab Hab^T = I + Hab^2 (Hab antisymmetric)
        Gfull = np.zeros((m + m, m + m))
        Gfull[:m, :m] = Hab; Gfull[:m, m:] = R; Gfull[m:, :m] = -R.T; Gfull[m:, m:] = Hab.T   # C copy (M_C*2 = m)
        if np.linalg.norm(Gfull @ Gfull + np.eye(2 * m)) > 1e-8:
            continue
        nC = 2 * MC
        if nC != m:  # pad C with vacuum modes
            pad = nC - m
            Gp = np.zeros((m + nC, m + nC)); Gp[:2 * m, :2 * m] = Gfull
            for j in range(pad // 2):
                Gp[2 * m + 2 * j, 2 * m + 2 * j + 1] = 1; Gp[2 * m + 2 * j + 1, 2 * m + 2 * j] = -1
            Gfull = Gp
        psi = gaussian_state_from_cov(Gfull, gm)
        g2, Zv, E = gm2_np(psi, MA, MB, MC)
        K = S_.T @ S_
        sig2 = np.linalg.eigvalsh(K)
        pred = float(np.prod((1 + sig2 ** 2) / (1 + sig2)))
        worst = max(worst, abs(pred - math.exp(-2 * g2)))
        done += 1
    return worst
for part in [(1, 1, 2), (2, 1, 3), (1, 2, 3)]:
    w = test_sec33(*part)
    print(f"    Sec. 3.3 formula (Gam_AA=Gam_BB=0) on {part}: max |prod (1+s^4)/(1+s^2) - Z/(E_A E_B E_C)| = {w:.2e}")
out['E3'] = dict(per_factor_min=str(fmin))

# ---------------------------------------------------------------- E4  covers(S,T) on a finite case bank
cases = []
grid = [Fr(k, 4) for k in range(-4, 5)]
for sector in (+1, -1):
    for a, b, c in itertools.product(grid, repeat=3):
        # realizable in sector: all four weights >= 0
        if sector == +1:
            p = [(1 + a + b + c) / 4, (1 + a - b - c) / 4, (1 - a + b - c) / 4, (1 - a - b + c) / 4]
        else:
            p = [(1 - a - b - c) / 4, (1 - a + b + c) / 4, (1 + a - b + c) / 4, (1 + a + b - c) / 4]
        if min(p) < 0: continue
        EA, EB, EC = (1 + a * a) / 2, (1 + b * b) / 2, (1 + c * c) / 2
        Zv = (1 + a ** 4 + b ** 4 + c ** 4 + 4 * sector * a * b * c) / 8
        cases.append(dict(sector=sector, abc=(a, b, c), S=(EA, EB, EC), T=Zv,
                          bit=(1 if sector * a * b * c > 0 else (-1 if sector * a * b * c < 0 else 0))))
print(f"E4  case bank: {len(cases)} (1,1,1) states (both sectors, local parities on the 1/4 grid); order = list order "
      f"(sector +1 first, then (a,b,c) lexicographic); least pair = smallest j0, then smallest i0")
def covers(cases, key):
    seen = {}
    for j, cse in enumerate(cases):
        k = key(cse)
        if k in seen:
            for i in seen[k]:
                if cases[i]['T'] != cse['T']:
                    return ('Collision', i, j)
            seen[k].append(j)
        else:
            seen[k] = [j]
    return ('Determined', None, None)
res = covers(cases, lambda x: x['S'])
print("    covers(S = purities, T = Z):", res[0])
if res[0] == 'Collision':
    i0, j0 = res[1], res[2]
    for nm, k in (('i0', i0), ('j0', j0)):
        cse = cases[k]
        print(f"      {nm} = case {k}: sector {cse['sector']:+d}, (a,b,c) = {tuple(str(v) for v in cse['abc'])}, "
              f"S = {tuple(str(v) for v in cse['S'])}, T = Z = {cse['T']}, sign(eps abc) = {cse['bit']}")
res2 = covers(cases, lambda x: (x['S'], x['bit']))
print("    repaired record S' = (E_A, E_B, E_C, sign(eps*a*b*c)):", res2[0], "(one added bit)")
# the repair is the minimum: one bit is needed (a collision exists) and one bit suffices; derive the formula
print("    derived formula: Z = (1 + a^4 + b^4 + c^4 + 4*sign*|abc|)/8 with a^2 = 2E_A-1, b^2 = 2E_B-1, c^2 = 2E_C-1")
ok_formula = all(c_['T'] == (1 + (2*c_['S'][0]-1)**2 + (2*c_['S'][1]-1)**2 + (2*c_['S'][2]-1)**2) / 8 + Fr(c_['bit'], 2) *
                 Fr(abs(c_['abc'][0]*c_['abc'][1]*c_['abc'][2])) for c_ in cases)
print("    formula reproduces T on every case:", ok_formula)
out['E4'] = dict(n_cases=len(cases), covers_S=res[0], least_pair=[res[1], res[2]],
                 pair=[dict(sector=cases[k]['sector'], abc=[str(v) for v in cases[k]['abc']], T=str(cases[k]['T'])) for k in (res[1], res[2])],
                 covers_repaired=res2[0], formula_ok=bool(ok_formula))
json.dump(out, open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'check_extras.json'), 'w'), indent=1, default=str)
print("DONE")
