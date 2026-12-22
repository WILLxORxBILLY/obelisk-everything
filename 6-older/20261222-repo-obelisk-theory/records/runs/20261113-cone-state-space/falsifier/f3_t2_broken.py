"""f3: T2, the fold's conditions broken (tracker #203).

Laws on the cone's region (all from the records' definitions in TheWall.lean):
  L0  halfRate p q                 item 5's law (control)
  L1  halfRate4 pD qD pA qA        (i)  half cells, a different profile on each kind of link
  L2  wallRate p q p q             (ii) surface places as whole cells, one profile
      = the square's rates restricted to the places, i.e. (iii) the plain triangle with moves
        across the diagonal blocked (shown equal exactly in f1 part G)
  L3  wallRate pD qD pA qA         whole cells and two profiles (C-072 items 1 to 4's law)
Two measures of hidden information:
  H_unf  shared information of the normalised unfolding (zero exactly on folded products,
         i.e. patterns whose unfolding is m (x) m)
  D_OB   relative entropy of the normalised pattern to its out-and-back (C-074 closed form;
         zero exactly on cone products f(d)g(a))
From exact products: the first-order rates of the logarithm's square differences (exact
rationals) on every C-069 unit square (wall / deeper) and every diagonal half-square
(k,k),(k+1,k+1) against (k+1,k) twice; the second-order coefficient kappa with
measure ~ kappa t^2 (exact derivative, checked against exp(tM) at small t); the long-time value
(stationary state). From random starts: how often each measure rises on a time grid.
Adopts nothing.
"""
import math
import random
import sys
from fractions import Fraction as F
import numpy as np
from scipy.linalg import expm, null_space
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from cone_lib import *
print("tracker #203 falsifier: " + __file__.rsplit("/", 1)[-1] + " (agent-written 2026-11-13, adopts nothing)")

random.seed(2032)
TOL = 1e-12


def rr(lo=1, hi=6):
    return F(random.randint(lo, hi), random.randint(lo, hi))


def folded_product(m, n):
    return [m[d] * m[a] * (1 if d == a else 2) for (d, a) in places(n)]


def cone_product(f, g, n):
    return [f[d] * g[a] for (d, a) in places(n)]


def laws(n):
    p = [rr() for _ in range(n - 1)]
    q = [rr() for _ in range(n - 1)]
    pA = [rr() for _ in range(n - 1)]
    qA = [rr() for _ in range(n - 1)]
    return {
        'L0 half cells, one profile (fold)': halfRate(p, q, n),
        'L1 half cells, two profiles': halfRate4(p, q, pA, qA, n),
        'L2 whole cells, one profile (= blocked triangle)': wallRate(p, q, p, q, n),
        'L3 whole cells, two profiles': wallRate(p, q, pA, qA, n),
    }, (p, q, pA, qA)


def rates_on_squares(v, R, n):
    nf = netFlow(R, v)
    ell = [nf[i] / v[i] for i in range(len(v))]
    sq = [(s['w'], s['wall'], sq_lin(ell, n, s)) for s in unit_squares(n)]
    dg = [(d['k'], diag_lin(ell, n, d)) for d in diag_halfsquares(n)]
    return nf, ell, sq, dg


def kappa_H(v, nf, n):
    """Second-order coefficient of H_unf at a folded product: H ~ kappa t^2,
    kappa = 1/2 sum (Udot - mdot m - m mdot)^2 / (m m), U normalised."""
    T = sum(v, F(0))
    U = [x / T for x in fold(v, n)]
    Ud = [x / T for x in fold(nf, n)]
    m = rowTot(U, n)
    md = rowTot(Ud, n)
    s = F(0)
    for i in range(n):
        for j in range(n):
            e = Ud[i * n + j] - md[i] * m[j] - m[i] * md[j]
            s += e * e / (m[i] * m[j])
    return s / 2


def kappa_D(v, nf, n):
    """Second-order coefficient of D_OB at a cone product: D ~ kappa t^2,
    kappa = 1/2 sum (vdot - d/dt outBack)^2 / v, everything normalised; the derivative of the
    closed form is taken by an exact central difference with h = 10^-40 (error ~ h^2)."""
    T = sum(v, F(0))
    vn = [x / T for x in v]
    vd = [x / T for x in nf]
    h = F(1, 10 ** 40)
    plus = outBack([a + h * b for a, b in zip(vn, vd)], n)
    minus = outBack([a - h * b for a, b in zip(vn, vd)], n)
    obd = [(a - b) / (2 * h) for a, b in zip(plus, minus)]
    s = F(0)
    for a, b, c in zip(vd, obd, vn):
        e = a - b
        s += e * e / c
    return s / 2


def stationary(R):
    M = to_np(generator(R))
    ns = null_space(M)
    x = ns[:, 0]
    x = x / x.sum()
    return x


def measures_float(v, n, A):
    return H_from_U(A @ v, n), D_outback(list(v / v.sum()), n)


print("T2: the fold's conditions broken. Exact first-order rates of the log square differences.")
summary = []
for n in range(3, 8):
    A = fold_matrix(n)
    for draw in range(2):
        L, prof = laws(n)
        p, q, pA, qA = prof
        print(f"\n===== n={n} draw={draw}: p={[str(x) for x in p]} q={[str(x) for x in q]} "
              f"pA={[str(x) for x in pA]} qA={[str(x) for x in qA]}")
        m = [F(random.randint(1, 9)) for _ in range(n)]
        f = [F(random.randint(1, 9)) for _ in range(n)]
        g = [F(random.randint(1, 9)) for _ in range(n)]
        starts = {'folded product (H_unf = 0)': folded_product(m, n),
                  'cone product (D_OB = 0)': cone_product(f, g, n)}
        for lname, R in L.items():
            M = to_np(generator(R))
            vst = stationary(R)
            Hst, Dst = measures_float(vst, n, A)
            print(f"  {lname}: stationary state H_unf = {Hst:.3e}, D_OB = {Dst:.3e}")
            for sname, v in starts.items():
                nf, ell, sq, dg = rates_on_squares(v, R, n)
                wall_nz = [w for w, wall, r in sq if wall and r != 0]
                deep_nz = [w for w, wall, r in sq if not wall and r != 0]
                diag_nz = [k for k, r in dg if r != 0]
                which = 'H_unf' if 'folded' in sname else 'D_OB'
                if which == 'H_unf':
                    kap = kappa_H(v, nf, n)
                else:
                    kap = kappa_D(v, nf, n)
                # check kappa against exp(tM) at small t
                v0 = np.array([float(x) for x in v])
                chk = []
                for t in [1e-2, 1e-3, 1e-4]:
                    vt = expm(t * M) @ v0
                    Ht, Dt_ = measures_float(vt, n, A)
                    chk.append((Ht if which == 'H_unf' else Dt_) / t ** 2)
                # long run along a grid: does the measure rise, and to what?
                E = expm(0.05 * M)
                vt = v0.copy()
                vals = [measures_float(vt, n, A)[0 if which == 'H_unf' else 1]]
                for _ in range(400):
                    vt = E @ vt
                    vals.append(measures_float(vt, n, A)[0 if which == 'H_unf' else 1])
                print(f"    from {sname}: {which} rate of log square differences nonzero at "
                      f"wall squares {len(wall_nz)}/{sum(1 for s in sq if s[1])}, deeper squares {len(deep_nz)}/"
                      f"{sum(1 for s in sq if not s[1])}, diagonal half-squares {len(diag_nz)}/{len(dg)}; "
                      f"kappa = {float(kap):.4e} (measure/t^2 from exp(tM): {chk[0]:.4e} at t=1e-2, {chk[1]:.4e} at t=1e-3, "
                      f"{chk[2]:.4e} at t=1e-4); "
                      f"value at t=20: {vals[-1]:.3e}, max along run {max(vals):.3e}"
                      + (f"; deeper squares hit: {deep_nz} (all have b = a - 1, one row in from the wall: "
                         f"{all(w[1] == w[0] - 1 for w in deep_nz)})" if deep_nz else ''))
                if n <= 4 and draw == 0:
                    for w, wall, r in sq:
                        print(f"        square w={w}{' (wall)' if wall else ''}: rate {r}")
                    for k, r in dg:
                        print(f"        diagonal half-square k={k}: rate {r}")
                summary.append(dict(n=n, law=lname, start=sname, which=which, wall=len(wall_nz),
                                    deep=len(deep_nz), diag=len(diag_nz), kap=float(kap), Hst=Hst, Dst=Dst,
                                    end=vals[-1], mx=max(vals)))

print("\n===== random starts: how often does each measure rise on a grid (t = 0..20 in steps of 0.02)?")
rise_stats = {}
for n in range(3, 8):
    A = fold_matrix(n)
    for draw in range(2):
        L, prof = laws(n)
        for lname, R in L.items():
            M = to_np(generator(R))
            E = expm(0.02 * M)
            for trial in range(6):
                v0 = np.array([float(random.randint(1, 99)) for _ in places(n)])
                if trial >= 3:  # near a product of the other kind: small perturbations
                    mm = [random.randint(1, 9) for _ in range(n)]
                    base = np.array([float(x) for x in folded_product(mm, n)]) if trial == 3 else \
                        np.array([float(random.randint(1, 9) * random.randint(1, 9)) for _ in places(n)])
                    v0 = base * (1 + 1e-3 * np.array([random.uniform(-1, 1) for _ in places(n)]))
                vt = v0.copy()
                Hs, Ds = [], []
                for _ in range(1000):
                    h, d = measures_float(vt, n, A)
                    Hs.append(h); Ds.append(d)
                    vt = E @ vt
                rh = max(b - a for a, b in zip(Hs, Hs[1:]))
                rd = max(b - a for a, b in zip(Ds, Ds[1:]))
                st = rise_stats.setdefault(lname, dict(runs=0, H=0, D=0, maxH=-1, maxD=-1))
                st['runs'] += 1
                st['H'] += rh > TOL
                st['D'] += rd > TOL
                st['maxH'] = max(st['maxH'], rh)
                st['maxD'] = max(st['maxD'], rd)
for lname, st in rise_stats.items():
    print(f"  {lname}: {st['runs']} runs; H_unf rose in {st['H']} (largest rise {st['maxH']:.3e}); "
          f"D_OB rose in {st['D']} (largest rise {st['maxD']:.3e})")

print("\n===== SUMMARY: first-order location of creation from exact products (counts over n = 3..7, two draws)")
for lname in rise_stats:
    for which in ['H_unf', 'D_OB']:
        rows = [r for r in summary if r['law'] == lname and r['which'] == which]
        created = sum(r['kap'] > 0 for r in rows)
        print(f"  {lname}, {which} from its own products: created (kappa > 0) in {created}/{len(rows)}; "
              f"nonzero rates at wall squares in {sum(r['wall'] > 0 for r in rows)}, at deeper squares in "
              f"{sum(r['deep'] > 0 for r in rows)}, at diagonal half-squares in {sum(r['diag'] > 0 for r in rows)}; "
              f"stationary value range {min(r['Hst' if which == 'H_unf' else 'Dst'] for r in rows):.2e}.."
              f"{max(r['Hst' if which == 'H_unf' else 'Dst'] for r in rows):.2e}")

print("\n===== SUMMARY: how much (kappa: measure ~ kappa t^2 from the product; max along the run t = 0..20; stationary value)")
for lname in rise_stats:
    for which in ['H_unf', 'D_OB']:
        rows = [r for r in summary if r['law'] == lname and r['which'] == which]
        print(f"  {lname}, {which}: kappa {min(r['kap'] for r in rows):.3e}..{max(r['kap'] for r in rows):.3e}; "
              f"max along run {min(r['mx'] for r in rows):.3e}..{max(r['mx'] for r in rows):.3e}; "
              f"value at t=20 {min(r['end'] for r in rows):.3e}..{max(r['end'] for r in rows):.3e}")
