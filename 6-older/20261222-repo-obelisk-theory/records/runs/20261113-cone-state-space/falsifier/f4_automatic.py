"""f4: what in T1 is automatic, and what refutes or limits it (tracker #203).

  A. The records' discrete step from an exact folded product: exact identity
     U' = m' m'^T - tau^2 delta delta^T (delta = G m, m' = m + tau delta), so H > 0 after one
     step whenever m is not stationary; H(1) against 1/2 tau^4 (sum delta^2 / m')^2.
  B. Why: exact identity I + tau (G (+) G) = 1/2 (K (x) I) + 1/2 (I (x) K), K = I + 2 tau G. Each
     branch is a product channel (data processing applies), the mixture is not.
  C. The product step (I + tau G) (x) (I + tau G), which is not the records' law, never raises H
     on the same starts (data processing).
  D. Monotonicity is data processing for any two independent walkers: random dense generators
     (not birth-death, not reversible), same or different on the two coordinates, random
     positive starts; H never rises. Nothing about the cone enters beyond item 5.
  E. Item 5 allows any real rates. With one negative rate the step out of positivity and rises
     of H are tested in continuous time.
  F. The two zero sets differ by C-057's area weight: uniform pattern (D_OB = 0, H_unf > 0),
     folded product (H_unf = 0, D_OB > 0); and H_unf = KL(v || v*) + KL(v* || folded product)
     with v* the fit of (area weight) x (cone product) to v's two readings (Pythagorean check).
  G. The late ratio 4 is generic, not universal: rate one everywhere, reflection-symmetric starts,
     ratio 4 lam2/lam1 (12 at n = 3); and a float start with no (1,1) dependence, ratio
     2(lam1 + lam2)/lam1 over the window before round-off restores the (1,1) mode.
  H. Discrete step: the exact mode formula for the dependence against the simulated H.
Adopts nothing.
"""
import math
import random
import sys
from fractions import Fraction as F
import numpy as np
from scipy.linalg import expm
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from cone_lib import *
print("tracker #203 falsifier: " + __file__.rsplit("/", 1)[-1] + " (agent-written 2026-11-13, adopts nothing)")

random.seed(4203)
np.random.seed(4203)
TOL = 1e-12


def rr(lo=1, hi=6):
    return F(random.randint(lo, hi), random.randint(lo, hi))


def folded_product(m, n):
    return [m[d] * m[a] * (1 if d == a else 2) for (d, a) in places(n)]


def matvec(G, x):
    return [sum((G[i][j] * x[j] for j in range(len(x))), F(0)) for i in range(len(G))]


print("A. records' discrete step from exact folded products")
for n in range(3, 8):
    p = [rr() for _ in range(n - 1)]
    q = [rr() for _ in range(n - 1)]
    G = generator(nbRate(p, q, n))
    Rh = halfRate(p, q, n)
    out = max(sum(Rh[i][j] for j in range(len(Rh)) if j != i) for i in range(len(Rh)))
    m = [F(random.randint(1, 9)) for _ in range(n)]
    T = sum(m)
    m = [x / T for x in m]
    v = folded_product(m, n)
    delta = matvec(G, m)
    for fac in [F(1), F(1, 10), F(1, 100), F(1, 1000)]:
        tau = fac / out
        v1 = flowStep(tau, Rh, v)
        U1 = fold(v1, n)
        mp = [m[i] + tau * delta[i] for i in range(n)]
        ident = all(U1[i * n + j] == mp[i] * mp[j] - tau * tau * delta[i] * delta[j] for i in range(n) for j in range(n))
        H1 = H_unfold(v1, n)
        pred = float(tau ** 4 * sum(d * d / x for d, x in zip(delta, mp)) ** 2 / 2)
        print(f"  n={n} tau={str(tau):>10s}: identity exact {ident}; H before 0, after one step {H1:.4e}; "
              f"1/2 tau^4 (sum delta^2/m')^2 = {pred:.4e}; ratio {H1 / pred:.6f}")

print("\nB. the records' step on the square is a mixture of two product channels")
for n in range(2, 6):
    p = [rr() for _ in range(n - 1)]
    q = [rr() for _ in range(n - 1)]
    G = generator(nbRate(p, q, n))
    tau = rr()
    I = [[F(int(i == j)) for j in range(n)] for i in range(n)]
    K = [[I[i][j] + 2 * tau * G[i][j] for j in range(n)] for i in range(n)]
    step = [[I[i][k] * I[j][l] + tau * (G[i][k] * I[j][l] + I[i][k] * G[j][l]) for k in range(n) for l in range(n)]
            for i in range(n) for j in range(n)]
    mix = [[(K[i][k] * I[j][l] + I[i][k] * K[j][l]) / 2 for k in range(n) for l in range(n)]
           for i in range(n) for j in range(n)]
    Msq = generator(sqRate(p, q, n))
    rec = [[int(a == b) + tau * Msq[r][c] for c, b in enumerate(range(n * n)) for a in [r]] for r in range(n * n)]
    print(f"  n={n} tau={tau}: I + tau(G(+)G) == 1/2(K(x)I) + 1/2(I(x)K) exactly: {step == mix}; "
          f"== the records' square step matrix: {rec == step}")

print("\nC. the product step (not the records' law) on starts where the records' step raised H")


def H_series_step(S, v0, n, A, steps):
    v = v0.copy()
    Hs = [H_from_U(A @ v, n)]
    for _ in range(steps):
        v = S @ v
        Hs.append(H_from_U(A @ v, n))
    return Hs


for n in range(3, 8):
    p = [rr() for _ in range(n - 1)]
    q = [rr() for _ in range(n - 1)]
    G = to_np(generator(nbRate(p, q, n)))
    Rh = halfRate(p, q, n)
    Mc = to_np(generator(Rh))
    out = float(max(sum(Rh[i][j] for j in range(len(Rh)) if j != i) for i in range(len(Rh))))
    A = fold_matrix(n)
    I = index(n)
    for name in ['near folded product', 'point mass below surface']:
        if name == 'near folded product':
            m = np.array([random.randint(1, 20) for _ in range(n)], float)
            v0 = np.array([float(x) for x in folded_product(list(m), n)]) * (1 + 1e-3 * np.random.uniform(-1, 1, len(I)))
        else:
            v0 = np.full(len(I), 1e-6)
            v0[I[(n - 1, 0)]] = 1.0
        for fac in [0.1, 0.5, 1.0]:
            tau = fac / out
            Srec = np.eye(len(I)) + tau * Mc
            Hrec = H_series_step(Srec, v0, n, A, 300)
            # product step on the square, read back through the fold
            K1 = np.eye(n) + tau * G
            Ksq = np.kron(K1, K1)
            U = A @ v0
            Hp = [H_from_U(U, n)]
            for _ in range(300):
                U = Ksq @ U
                Hp.append(H_from_U(U, n))
            rr_ = max(b - a for a, b in zip(Hrec, Hrec[1:]))
            rp = max(b - a for a, b in zip(Hp, Hp[1:]))
            print(f"  n={n} {name:26s} tau={fac}/out: largest rise, records' step {rr_:+.3e}; product step {rp:+.3e}"
                  f"  (product step nonnegative: {bool((K1 >= 0).all())})")

print("\nD. data processing for two independent walkers with arbitrary generators")
worst = -1.0
runs = 0
for n in range(2, 8):
    for trial in range(20):
        G1 = np.random.uniform(0.05, 5, (n, n))
        np.fill_diagonal(G1, 0)
        G1 = G1.T - np.diag(G1.sum(axis=1))  # generator acting on distributions (columns)
        same = trial % 2 == 0
        if same:
            G2 = G1
        else:
            G2 = np.random.uniform(0.05, 5, (n, n))
            np.fill_diagonal(G2, 0)
            G2 = G2.T - np.diag(G2.sum(axis=1))
        U0 = np.random.uniform(0.01, 1, (n, n))
        if same:
            U0 = U0 + U0.T
        for dt in [0.003, 0.05]:
            P1, P2 = expm(dt * G1), expm(dt * G2)
            U = U0.copy()
            Hs = [H_from_U(U.ravel(), n)]
            for _ in range(400):
                U = P1 @ U @ P2.T
                Hs.append(H_from_U(U.ravel(), n))
            worst = max(worst, max(b - a for a, b in zip(Hs, Hs[1:])))
            runs += 1
print(f"  {runs} runs (n = 2..7, dense random generators, same or different on the two coordinates): "
      f"largest rise of H {worst:+.3e} (tolerance {TOL})")

print("\nE. a negative rate (item 5's 'any real rates')")
for n in range(3, 7):
    p = [rr() for _ in range(n - 1)]
    q = [rr() for _ in range(n - 1)]
    p[0] = F(-1, 5)
    Rh = halfRate(p, q, n)
    M = to_np(generator(Rh))
    A = fold_matrix(n)
    nr, nneg, worst = 0, 0, -1.0
    for trial in range(20):
        v0 = np.array([float(random.randint(1, 99)) for _ in places(n)])
        E = expm(0.01 * M)
        v = v0.copy()
        Hs = [H_from_U(A @ v, n)]
        neg = False
        for _ in range(500):
            v = E @ v
            h = H_from_U(A @ v, n)
            if math.isnan(h):
                neg = True
                break
            Hs.append(h)
        r = max([b - a for a, b in zip(Hs, Hs[1:])] + [-1.0])
        nr += r > TOL
        nneg += neg
        worst = max(worst, r)
    print(f"  n={n}, p[0] = -1/5: of 20 positive starts, {nneg} left positivity within t = 5; "
          f"{nr} had a rise of H above tolerance before that (largest {worst:+.3e})")

print("\nF. the two zero sets, and how T1's H relates to out-and-back")
for n in range(2, 8):
    uni = [F(1)] * len(places(n))
    m = [F(random.randint(1, 9)) for _ in range(n)]
    fp = folded_product(m, n)
    print(f"  n={n}: uniform pattern D_OB = {D_outback(uni, n):.3e}, H_unf = {H_unfold(uni, n):.4e};"
          f" folded product H_unf = {H_unfold(fp, n):.3e}, D_OB = {D_outback(fp, n):.4e}")


def weighted_fit(v, n, iters=5000):
    """Fit coneA(x) * alpha(d) beta(a) to v's two readings (floats, alternate scaling)."""
    P = places(n)
    w = [float(coneA(z)) for z in P]
    u, s = dnL(v, n), acL(v, n)
    al, be = [1.0] * n, [1.0] * n
    for _ in range(iters):
        for i in range(n):
            al[i] = u[i] / sum(w[P.index((i, a))] * be[a] for a in range(i + 1))
        for j in range(n):
            be[j] = s[j] / sum(w[P.index((d, j))] * al[d] for d in range(j, n))
    return [w[k] * al[d] * be[a] for k, (d, a) in enumerate(P)]


worst = 0.0
for n in range(2, 7):
    for trial in range(5):
        v = [float(random.randint(1, 99)) for _ in places(n)]
        T = sum(v)
        v = [x / T for x in v]
        vs = weighted_fit(v, n)
        # folded product with the same marginal as the unfolding of v*
        Us = fold_float(vs, n)
        mstar = [sum(Us[i * n + j] for j in range(n)) for i in range(n)]
        fp = [mstar[d] * mstar[a] * (1 if d == a else 2) for (d, a) in places(n)]
        lhs = H_from_U(fold_float(v, n), n)
        rhs = kl_terms(v, vs) + kl_terms(vs, fp)
        worst = max(worst, abs(lhs - rhs) / lhs)
print(f"  Pythagorean check H_unf(v) = KL(v||v*) + KL(v*||folded product of v*'s marginal), 25 random v: "
      f"largest relative difference {worst:.2e}")

print("\nG. the late ratio is 4 only for generic starts")
for n in range(3, 7):
    ones = [F(1)] * (n - 1)
    lam, phi_, pi_, L = line_spectrum(ones, ones, n)
    M = to_np(generator(halfRate(ones, ones, n)))
    A = fold_matrix(n)
    S = square(n)
    base = {}
    for (i, j) in S:
        base[(i, j)] = base[(j, i)] if (j, i) in base else F(random.randint(1, 50))
    r = n - 1
    Us = [(base[(i, j)] + base[(r - i, j)] + base[(i, r - j)] + base[(r - i, r - j)]) / 4 for (i, j) in S]
    v_sym = unfold_inv(Us, n)
    v_gen = [F(random.randint(1, 50)) for _ in places(n)]
    for name, v in [('generic', v_gen), ('reflection-symmetric', v_sym)]:
        v0 = np.array([float(x) for x in v])
        pred, mode = predicted_H_rate(list(A @ v0), n, lam, phi_)
        dt = 0.05 / pred
        E = expm(dt * M)
        vt = v0.copy()
        ts, Hs = [0.0], [H_from_U(A @ vt, n)]
        lo = max(1e-24, Hs[0] * 1e-22)
        for k in range(8000):
            vt = E @ vt
            ts.append((k + 1) * dt)
            Hs.append(H_from_U(A @ vt, n))
            if Hs[-1] < lo:
                break
        fit, npts = fit_rate(ts, Hs, lo=lo, hi=lo * 1e4)
        print(f"  rate one, n={n}, {name:21s}: fitted late rate/lam1 {fit / lam[1]:.4f}; mode prediction "
              f"{pred / lam[1]:.4f} {mode}; 4 lam2/lam1 = {4 * lam[2] / lam[1]:.4f}")
# float start with no (1,1) dependence, non-symmetric rates
for n in [4, 5, 6]:
    p = [rr() for _ in range(n - 1)]
    q = [rr() for _ in range(n - 1)]
    lam, phi_, pi_, L = line_spectrum(p, q, n)
    M = to_np(generator(halfRate(p, q, n)))
    A = fold_matrix(n)
    psi = phi_ * pi_[:, None]  # psi_a = pi phi_a (distributions' eigenvectors)
    m0 = pi_ + 0.3 * psi[:, 1] / np.abs(psi[:, 1]).max() * pi_.min()
    U0 = np.outer(m0, m0) + 0.2 * pi_.min() ** 2 * (np.outer(psi[:, 1], psi[:, 2]) + np.outer(psi[:, 2], psi[:, 1])) / (
        np.abs(psi[:, 1]).max() * np.abs(psi[:, 2]).max())
    assert (U0 > 0).all()
    v0 = np.array(unfold_inv(list(U0.ravel()), n))
    C, Dd = mode_coeffs(list(A @ v0), n, phi_)
    dt = 0.02 / (2 * (lam[1] + lam[2]))
    E = expm(dt * M)
    vt = v0.copy()
    ts, Hs = [0.0], [H_from_U(A @ vt, n)]
    for k in range(6000):
        vt = E @ vt
        ts.append((k + 1) * dt)
        Hs.append(H_from_U(A @ vt, n))
    fit, npts = fit_rate(ts, Hs, lo=Hs[0] * 1e-12, hi=Hs[0] * 1e-4)
    print(f"  n={n}, start with d_11 = {Dd[1, 1]:.1e} (float), d_12 = {Dd[1, 2]:.2e}: fitted rate/lam1 over H0*[1e-12, 1e-4] "
          f"{fit / lam[1]:.4f}; 2(lam1+lam2)/lam1 = {2 * (lam[1] + lam[2]) / lam[1]:.4f}; 4 = generic")

print("\nH. discrete step: exact mode formula for the dependence against simulation")
for n in [3, 5, 7]:
    p = [rr() for _ in range(n - 1)]
    q = [rr() for _ in range(n - 1)]
    lam, phi_, pi_, L = line_spectrum(p, q, n)
    Rh = halfRate(p, q, n)
    M = to_np(generator(Rh))
    out = float(max(sum(Rh[i][j] for j in range(len(Rh)) if j != i) for i in range(len(Rh))))
    A = fold_matrix(n)
    v0 = np.array([float(random.randint(1, 99)) for _ in places(n)])
    U0 = A @ v0
    C, Dd = mode_coeffs(list(U0), n, phi_)
    psi = phi_ * pi_[:, None]
    for fac in [0.1, 1.0]:
        tau = fac / out
        S = np.eye(len(v0)) + tau * M
        v = v0.copy()
        err = 0.0
        U00 = U0.reshape(n, n) / U0.sum()
        D0 = np.abs(U00 - np.outer(U00.sum(axis=1), U00.sum(axis=0))).max()
        for t in range(1, 201):
            v = S @ v
            U = (A @ v).reshape(n, n)
            U = U / U.sum()
            Dsim = U - np.outer(U.sum(axis=1), U.sum(axis=0))
            Dform = np.zeros((n, n))
            for a in range(1, n):
                for b in range(1, n):
                    coef = C[a, b] * (1 - tau * (lam[a] + lam[b])) ** t - C[a, 0] * C[0, b] * ((1 - tau * lam[a]) * (1 - tau * lam[b])) ** t
                    Dform += coef * np.outer(psi[:, a], psi[:, b])
            if np.abs(Dsim).max() > 1e-8 * D0:
                err = max(err, np.abs(Dsim - Dform).max() / np.abs(Dsim).max())
        print(f"  n={n} tau={fac}/out: largest relative difference, simulated dependence vs exact mode formula over 200 steps "
              f"(while the dependence is above 1e-8 of its start): {err:.2e}")
