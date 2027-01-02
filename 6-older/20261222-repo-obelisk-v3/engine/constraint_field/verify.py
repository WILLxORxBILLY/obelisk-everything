"""Check every mathematical claim of the shared conversation on canon's cone.

Run from the repository root:

    lab/.venv-lab/bin/python lab/constraint_field_reference/verify.py

Each check names the item of `lab/specs/constraint-field-adoption.md` it covers. It records the
measured error, the tolerance, and whether it passed, in `results.json` beside this file. The
script exits with status 1 if any check fails. No data is read except the repository's own
umpire RESULTS files, for item 2.3. Seed 20261121.
"""
import json
import sys
from pathlib import Path

import numpy as np
from scipy.optimize import minimize
from scipy.special import expit

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(HERE))

import cone  # noqa: E402
import field  # noqa: E402

SEED = 20261121
RESULTS = []


def record(item, name, error, tol, **detail):
    error = float(error)
    RESULTS.append({"item": item, "check": name, "error": error, "tolerance": tol,
                    "passed": bool(error <= tol), **{k: _plain(v) for k, v in detail.items()}})


def _plain(v):
    if isinstance(v, np.ndarray):
        return v.tolist()
    if isinstance(v, (np.floating, np.integer)):
        return v.item()
    if isinstance(v, (list, tuple)):
        return [_plain(u) for u in v]
    return v


def gap(a, b):
    return float(np.max(np.abs(np.asarray(a, dtype=float) - np.asarray(b, dtype=float))))


# ======================================================================= A. the first example

def acceptance():
    cells = cone.acceptance_layout()
    til = cone.tile(cells)
    B = til.B
    A, Bc, C = 0, 1, 2
    expected_B = np.array([[1, 0, 2 ** -0.5], [0, 1, 2 ** -0.5]])
    record("3.3", "two-patch layout: modes a, b and c = (a + b)/sqrt 2 on actual cone footprints",
           gap(B, expected_B), 1e-14, tiles=len(til.area))

    # History 1: nothing, then A = 1.
    h1 = field.GaussianField(B, lam=1.0, R=1.0)
    h1.observe(A, 1.0)
    x1, trace1 = h1.relax_local(40.0, record_every=10)
    record("3.1", "no earlier observation, then A = 1: field settles at (1/2, 0)", gap(x1, [0.5, 0.0]), 1e-12)
    e_c1 = np.array([e[C] for _, _, _, e in trace1])
    xb1 = np.array([x[1] for _, x, _, _ in trace1])
    record("3.1", "no earlier observation: C never emits and patch B never moves",
           max(np.max(np.abs(e_c1)), np.max(np.abs(xb1))), 0.0)

    # History 2: C = 0 first.
    h2 = field.GaussianField(B, lam=1.0, R=1.0)
    h2.observe(C, 0.0)
    x2c, _ = h2.relax_local(40.0)
    m_c, P_c = h2.equilibrium()
    record("3.1", "C = 0 leaves both means at zero", gap(x2c, [0, 0]), 1e-15)
    record("3.1", "C = 0 makes the covariance [[3/4, -1/4], [-1/4, 3/4]]",
           gap(P_c, [[0.75, -0.25], [-0.25, 0.75]]), 1e-15)
    common, contrast = np.array([1, 1]) / np.sqrt(2), np.array([1, -1]) / np.sqrt(2)
    record("3.1", "common mode variance halves, contrast variance stays 1",
           max(abs(common @ P_c @ common - 0.5), abs(contrast @ P_c @ contrast - 1.0)), 1e-15)
    bits_entropy = field.gaussian_entropy_bits(np.eye(2)) - field.gaussian_entropy_bits(P_c)
    bits_formula = field.transfer(np.zeros(3), B.T @ np.eye(2) @ B, 1.0, C)[2]
    record("3.1", "the zero observation carries half a bit: entropy drop and 1/2 log2(1 + Sigma_cc/R)",
           max(abs(bits_entropy - 0.5), abs(bits_formula - 0.5)), 1e-14)

    # Then A = 1, traced through the loop.
    h2.observe(A, 1.0)
    x2, trace2 = h2.relax_local(40.0, x0=x2c, record_every=1)
    record("3.1", "earlier C = 0, then A = 1: field settles at (3/7, -1/7)", gap(x2, [3 / 7, -1 / 7]), 1e-12)
    times = np.array([t for t, _, _, _ in trace2])
    e_c = np.array([e[C] for _, _, _, e in trace2])
    r_c = np.array([r[C] for _, _, r, _ in trace2])
    xb = np.array([x[1] for _, x, _, _ in trace2])
    # B holds no evidence and A's footprint misses B's tile, so B can move only through C's write:
    # at every recorded moment dx_B/dt must be exactly -lam x_B + B[b, C] e_C.
    through_c = max(abs(h2.rhs_local(x)[1] - (-x[1] + B[1, C] * e[C])) for _, x, _, e in trace2)
    record("3.1", "the path: A writes, C's return rises, C emits negative, and B moves only through C's write",
           through_c + (0.0 if (B[1, A] == 0 and h2.n[Bc] == 0 and r_c[1] > 0 and e_c.min() < 0
                               and xb.max() <= 0.0 and xb[-1] < 0) else 1.0), 1e-15,
           min_emission_C=e_c.min(), time_of_min_emission_C=times[int(np.argmin(e_c))],
           n_C_unchanged=h2.n[C])

    # Transfer at B from the coming A observation, given C = 0.
    mu, Sigma = field.exterior_belief(B, m_c, P_c)
    gain, reduction, _ = field.transfer(mu, Sigma, 1.0, A)
    record("3.6", "expected squared error at B: 3/4 before, 5/7 after, reduction 1/28",
           max(abs(Sigma[Bc, Bc] - 0.75), abs(Sigma[Bc, Bc] - reduction[Bc] - 5 / 7),
               abs(reduction[Bc] - 1 / 28)), 1e-15)
    rng = np.random.default_rng(SEED)
    f = rng.multivariate_normal(m_c, P_c, size=400_000)
    y = f[:, 0] + rng.normal(size=len(f))
    before = np.mean((f[:, 1] - mu[Bc]) ** 2)
    after = np.mean((f[:, 1] - (mu[Bc] + gain[Bc] * (y - mu[A]))) ** 2)
    record("3.6", "Monte Carlo of the 1/28 reduction at B (400,000 draws)",
           abs((before - after) - 1 / 28), 2e-3, measured=before - after)
    S = Sigma[A, A] + 1.0
    gs = np.linspace(1e-3, 2.0, 400)
    worst = np.max(field.gain_benefit(gs, Sigma[Bc, A], S))
    record("3.6", "every positive gain to B makes its expected error worse; the correct gain is -1/7",
           max(worst, 0.0) + abs(gain[Bc] + 1 / 7) + abs(field.gain_benefit(gain[Bc], Sigma[Bc, A], S) - 1 / 28),
           1e-15, best_positive_gain_benefit=worst)

    # Densified polarity: n observations of C.
    errs = []
    for n in range(0, 13):
        hn = field.GaussianField(B, 1.0, 1.0)
        for _ in range(n):
            hn.observe(C, 0.0)
        _, P = hn.equilibrium()
        errs.append(abs(P[0, 1] / np.sqrt(P[0, 0] * P[1, 1]) + n / (n + 2)))
    record("3.5", "Corr(A, B | n observations of C) = -n/(n + 2) for n = 0 to 12", max(errs), 1e-14)

    # The stored-corrections loop forgets the constraint.
    once1 = field.write_once(B, 1.0, 1.0, [(A, 1.0)])
    once2 = field.write_once(B, 1.0, 1.0, [(C, 0.0), (A, 1.0)])
    record("3.2", "write-once residuals: the C = 0 observation leaves no trace, B stays exactly 0",
           max(gap(once1, once2), abs(once2[1])), 0.0, write_once_field=once2)
    record("3.1", "same current mean, same next input, different correct next state",
           0.0 if gap(x1, x2) > 0.1 and gap(x2c, np.zeros(2)) == 0.0 else 1.0, 0.0,
           history_without=x1, history_with=x2)
    return B


# ======================================================================= B. geometry on the cone

def geometry():
    cells = cone.reference_layout()
    til = cone.tile(cells)
    B = til.B
    areas = np.array([c.area for c in cells])
    record("3.3", "footprint areas: exact formula against quadrature of sqrt(2)(1 - t) dt dtheta",
           np.max(np.abs(cone.areas_by_quadrature(cells) / areas - 1)), 2e-3)
    tile_sums = np.array([til.area[til.B[:, i] > 0].sum() for i in range(len(cells))])
    record("3.3", "every footprint is exactly a union of tiles", gap(tile_sums, areas), 1e-14,
           footprints=len(cells), tiles=len(til.area))
    K_exact = cone.balanced_overlaps(cells)
    K = field.gram(B)
    record("3.3", "K = B*B equals shared area over the geometric mean of the areas", gap(K, K_exact), 1e-14)
    K_quad = cone.gram_by_quadrature(cells)
    record("3.3", "the same K by integrating the interior modes over the cone's interior",
           gap(K_quad, K_exact), 3e-3)
    eig = np.linalg.eigvalsh(K)
    record("3.3", "K is positive semidefinite with nonnegative entries; V has dimension 24",
           max(-eig.min(), -K.min(), 0.0) + (0 if np.linalg.matrix_rank(K, tol=1e-10) == 24 else 1),
           1e-12, min_eigenvalue=eig.min(), max_eigenvalue=eig.max())

    shared = cone.area_overlaps(cells)
    Tr = shared / areas[:, None]              # T_ij: receiver i, writer j
    record("2.4", "reciprocity a_i T_ij = a_j T_ji", gap(areas[:, None] * Tr, (areas[:, None] * Tr).T), 1e-15)
    D = np.diag(areas)
    record("2.4", "D T = area overlaps = T^T D", max(gap(D @ Tr, shared), gap(Tr.T @ D, shared)), 1e-15)
    worst, cycles = 0.0, 0
    n = len(cells)
    for i in range(n):
        for j in range(i + 1, n):
            for k in range(j + 1, n):
                if shared[i, j] > 0 and shared[j, k] > 0 and shared[k, i] > 0:
                    prod = (Tr[i, j] / Tr[j, i]) * (Tr[j, k] / Tr[k, j]) * (Tr[k, i] / Tr[i, k])
                    worst = max(worst, abs(np.log(prod)))
                    cycles += 1
    record("2.4", "around every closed three-cell cycle the forward/reverse ratios multiply to 1",
           worst, 1e-13, cycles=cycles)

    rng = np.random.default_rng(SEED + 1)
    Kp = np.linalg.pinv(K)
    errs = []
    for _ in range(50):
        dr = K @ rng.normal(size=n)                  # an admissible change of returns
        dx = B @ Kp @ dr
        z = rng.normal(size=B.shape[0])
        z -= field.projector(B) @ z                   # a change the cells cannot see
        errs.append(max(abs(dr @ Kp @ dr - dx @ dx), gap(B.T @ dx, dr),
                        max(0.0, dx @ dx - (dx + z) @ (dx + z))))
    record("3.3", "smallest field change for an admissible return change is dr^T K^+ dr", max(errs), 1e-12)
    x = field.projector(B) @ rng.normal(size=B.shape[0])
    record("3.7", "on V the returns determine the field: x = B K^+ r", gap(B @ Kp @ (B.T @ x), x), 1e-13)
    return cells, til


# ======================================================================= C. dynamics and readouts

def dynamics(cells, til):
    B = til.B
    T, N = B.shape
    rng = np.random.default_rng(SEED + 2)
    lam = 1.0
    R = rng.uniform(0.5, 2.0, N)
    truth = rng.normal(size=T) / np.sqrt(lam)
    order = rng.permutation(np.repeat(np.arange(N), 4))           # 96 arrivals
    obs = [(int(i), float(B[:, i] @ truth + np.sqrt(R[i]) * rng.normal())) for i in order]

    F = field.GaussianField(B, lam, R)
    dt = 0.2 / (lam + np.max(np.linalg.eigvalsh(field.gram(B))) * np.max(4 / R))
    K = field.gram(B)
    r = np.zeros(N)
    worst_traj = 0.0
    for i, y in obs:
        F.observe(i, y)
        steps = 40
        x_before = F.x.copy()
        _, rec = F.relax_local(steps * dt, dt=dt, record_every=1)
        _, rs = field.relax_returns(B.T @ x_before, K, lam, F.u, F.w, steps * dt, dt)
        worst_traj = max(worst_traj, max(gap(B.T @ xr, rr) for (_, xr, _, _), rr in zip(rec, rs)))
    record("3.9", "full field against the reduced return recurrence, along all 96 arrivals",
           worst_traj, 1e-12)
    x_settle = F.x.copy()
    x_end, rec = F.relax_local(40.0, dt=dt, record_every=50)
    m, P = F.equilibrium()
    record("3.4", "local loop's final distance from the exact equilibrium", gap(x_end, m), 1e-12)
    x_exact = F.exact(x_settle, 2.0)
    x_rk, _ = F.relax_local(2.0, x0=x_settle, dt=dt)
    record("3.4", "local loop against the exact propagator m + exp(-Qt)(x0 - m) over 2 time units",
           gap(x_rk, x_exact), 1e-9)
    F.x = x_end

    m_seq, P_seq = field.sequential_posterior(B, lam, R, obs)
    record("3.4", "posterior mean: direct solve against sequential Kalman inference", gap(m, m_seq), 1e-12)
    record("3.4", "posterior covariance: direct inverse against sequential inference", gap(P, P_seq), 1e-12)

    xs = [rng.normal(size=T) for _ in range(5)]
    record("3.4", "the loop is the gradient flow: rhs = -grad E", max(gap(F.rhs_local(x), -F.gradient(x)) for x in xs),
           1e-12)
    eps, x0 = 1e-6, xs[0]
    fd = np.array([(F.energy(x0 + eps * e) - F.energy(x0 - eps * e)) / (2 * eps) for e in np.eye(T)])
    record("3.4", "grad E by finite differences of E", gap(fd, F.gradient(x0)), 1e-6)
    energies = [F.energy(xr) for _, xr, _, _ in F.relax_local(5.0, x0=xs[1], dt=dt, record_every=1)[1]]
    record("3.4", "E never increases during relaxation", max(0.0, np.max(np.diff(energies))), 1e-12)
    worst = 0.0
    start = xs[2]
    for t in (0.1, 0.5, 1, 2, 5, 10):
        lhs = np.linalg.norm(F.exact(start, t) - m)
        worst = max(worst, lhs - np.exp(-lam * t) * np.linalg.norm(start - m))
    record("3.4", "contraction: |x(t) - m| <= exp(-lam t) |x(0) - m|", max(worst, 0.0), 1e-12)

    # Two clocks.
    n_before, s_before = F.n.copy(), F.s.copy()
    x_more, _ = F.relax_local(20.0, x0=m, dt=dt)
    _, P_more = F.equilibrium()
    record("3.4", "relaxing 20 more time units adds no evidence and leaves P unchanged",
           max(gap(x_more, m), gap(P_more, P), gap(F.n, n_before), gap(F.s, s_before)), 1e-12)
    G2 = field.GaussianField(B, lam, R)
    G2.n, G2.s = F.n.copy(), F.s.copy()
    i0, y0 = obs[0]
    G2.observe(i0, y0)
    _, P_dup = G2.equilibrium()
    record("3.4", "by contrast, counting one observation twice does shrink P (the distinction is real)",
           0.0 if np.trace(P) - np.trace(P_dup) > 1e-6 else 1.0, 0.0, trace_drop=np.trace(P) - np.trace(P_dup))
    one = field.GaussianField(np.array([[1.0]]), 1.0, 1.0)
    one.observe(0, 1.0)
    held, _ = one.relax_local(40.0)
    blind = 0.0
    for _ in range(4000):                 # dx/dt = (y - r) phi, with no prior and no evidence weight
        blind += 0.01 * (1.0 - blind)
    record("3.4", "one observation: the field settles at 1/2, while blind re-emission claims 1",
           abs(held[0] - 0.5) + (0.0 if blind > 1 - 1e-12 else 1.0), 1e-12, blind_recirculation=blind)

    mu, Sigma = field.exterior_belief(B, m, P)
    m_back, P_back = field.reconstruct(B, mu, Sigma)
    Pi = field.projector(B)
    record("3.7", "the exterior belief recovers the interior: m = L mu, P_V = L Sigma L*",
           max(gap(m_back, m), gap(P_back, Pi @ P @ Pi)), 1e-12)

    worst = 0.0
    for i in (0, 13):
        h = 1e-3
        src = h * B[:, i]
        xp, _ = F.relax_local(40.0, x0=m, dt=dt, source=src)
        worst = max(worst, gap((B.T @ xp - B.T @ m) / h, Sigma[:, i]))
    record("3.5", "a small source h phi_i moves every return by h Sigma_ji at equilibrium", worst, 1e-9)

    disjoint = (K < 1e-15) & (Sigma < -1e-6)
    record("3.5", "Sigma has negative entries though every overlap is >= 0; some disjoint pairs couple",
           0.0 if Sigma.min() < 0 and K.min() >= 0 and disjoint.any() else 1.0, 0.0,
           min_sigma=Sigma.min(), disjoint_pairs_with_negative_sigma=int(disjoint.sum() // 2))

    i_new = 7
    y_new = float(B[:, i_new] @ truth + np.sqrt(R[i_new]) * rng.normal())
    gain, reduction, bits = field.transfer(mu, Sigma, R[i_new], i_new)
    m2, P2 = field.sequential_posterior(B, lam, R, obs + [(i_new, y_new)])
    record("3.6", "transfer rule mu_j + Sigma_ji / S nu equals the full update at every cell",
           gap(mu + gain * (y_new - mu[i_new]), B.T @ m2), 1e-12)
    draws = rng.multivariate_normal(np.zeros(N), Sigma + 1e-13 * np.eye(N), size=200_000)
    nu = draws[:, i_new] + np.sqrt(R[i_new]) * rng.normal(size=len(draws))
    mc = np.mean(draws ** 2, axis=0) - np.mean((draws - np.outer(nu, gain)) ** 2, axis=0)
    record("3.6", "expected reduction Sigma_ji^2 / S by Monte Carlo at all cells (200,000 draws)",
           gap(mc, reduction), 4e-3 * Sigma.diagonal().max())
    record("3.7", "information gain 1/2 log2(1 + Sigma_ii / R_i) equals the entropy drop",
           abs(bits - (field.gaussian_entropy_bits(P) - field.gaussian_entropy_bits(P2))), 1e-12)
    j, theta = 5, mu[5] + 0.3 * np.sqrt(Sigma[5, 5])
    p = field.decision_probability(mu[j], Sigma[j, j], theta)
    latent = mu[j] + np.sqrt(Sigma[j, j]) * rng.normal(size=400_000)
    record("3.7", "the decision bit p = Phi((mu_j - theta) / sqrt Sigma_jj) is calibrated",
           abs(np.mean(latent > theta) - p), 3e-3, p=p)

    # Folds.
    S_new = Sigma[i_new, i_new] + R[i_new]
    mu_fold = mu + Sigma[:, i_new] / S_new * (y_new - mu[i_new])
    Sigma_fold = Sigma - np.outer(Sigma[:, i_new], Sigma[i_new, :]) / S_new
    mu_full, Sigma_full = field.exterior_belief(B, m2, P2)
    record("2.6", "the fold to (mu, Sigma) commutes with the update: pi o F = F-bar o pi",
           max(gap(mu_fold, mu_full), gap(Sigma_fold, Sigma_full)), 1e-12)
    return B, obs, R


def earlier_loop(B):
    rng = np.random.default_rng(SEED + 3)
    T, N = B.shape
    base = rng.normal(0, 0.5, N)
    obs = [(int(i), float(rng.random() < 0.5)) for i in rng.integers(0, N, 96)]
    K = field.gram(B)
    a = field.overlap_recurrence(K, 0.98, 0.4, obs, base)
    b = field.explicit_once(B, 0.98, 0.4, obs, base)
    record("1.9", "earlier loop: the overlap recurrence reproduces the explicit field exactly, with a "
           "nonlinear emission", gap(a, b), 1e-13)


# ======================================================================= D. binary law

def binary(B):
    rng = np.random.default_rng(SEED + 4)
    T, N = B.shape
    base = rng.normal(0, 0.5, N)
    truth = rng.normal(size=T)
    F = field.BinaryField(B, 1.0, base)
    for i in rng.permutation(np.repeat(np.arange(N), 4)):
        F.observe(int(i), float(rng.random() < expit(base[i] + B[:, i] @ truth)))
    x_newton = F.newton()
    x_flow = F.relax(40.0, dt=0.02)
    record("3.8", "binary law: the loop settles at the Newton MAP", gap(x_flow, x_newton), 1e-10)
    opt = minimize(F.loss, np.zeros(T), jac=lambda x: -F.rhs(x), method="L-BFGS-B",
                   options={"ftol": 1e-15, "gtol": 1e-12, "maxiter": 10_000})
    record("3.8", "the same MAP from an independent optimizer (L-BFGS)", gap(opt.x, x_newton), 1e-6)
    record("3.8", "the binary emission is -grad of the regularized cumulative logistic loss",
           gap(F.rhs(truth), -_fd_grad(F.loss, truth)), 1e-6)
    starts = [rng.normal(scale=2.0, size=T) for _ in range(3)]
    record("3.8", "one equilibrium from every starting field",
           max(gap(F.relax(40.0, x0=s, dt=0.02), x_newton) for s in starts), 1e-9)
    z = np.zeros(T)
    for _ in range(60):
        z = F.proximal_step(z, tau=2.0)
    record("3.8", "implicit (proximal) steps on the whole evidence objective reach the same MAP",
           gap(z, x_newton), 1e-10)
    record("3.8", "Laplace covariance is the inverse Hessian at the MAP (an approximation, see next)",
           0.0 if np.all(np.linalg.eigvalsh(F.hessian(x_newton)) > 0) else 1.0, 0.0)
    # One cell, one tile, five successes in five trials: MAP against the exact posterior mean.
    one = field.BinaryField(np.array([[1.0]]), 1.0, 0.0)
    for _ in range(5):
        one.observe(0, 1.0)
    grid = np.linspace(-12, 12, 200_001)
    logpost = np.array([-one.loss(np.array([g])) for g in grid])
    wts = np.exp(logpost - logpost.max())
    post_mean = np.sum(grid * wts) / np.sum(wts)
    map_one = one.newton()[0]
    record("3.8", "MAP is not the posterior mean for binary evidence (5 of 5 successes)",
           0.0 if abs(post_mean - map_one) > 1e-2 else 1.0, 0.0, map=map_one, posterior_mean=post_mean)
    once = field.write_once(B, 1.0, 0.4, [(i, y) for i, y in _binary_obs(F)], baseline=base, binary=True)
    record("3.8", "a newest-observation-only update is a different algorithm: it does not reach the MAP",
           0.0 if gap(once, x_newton) > 1e-3 else 1.0, 0.0, distance=gap(once, x_newton))


def _fd_grad(f, x, eps=1e-6):
    return np.array([(f(x + eps * e) - f(x - eps * e)) / (2 * eps) for e in np.eye(len(x))])


def _binary_obs(F):
    out = []
    for i in range(F.N):
        out += [(i, 1.0)] * int(F.s[i]) + [(i, 0.0)] * int(F.n[i] - F.s[i])
    return out


# ======================================================================= E. distinctions

def distinctions():
    # 1.7: matching outcomes are weaker than coherence.
    bell = np.zeros((4, 4))
    bell[0, 0] = bell[0, 3] = bell[3, 0] = bell[3, 3] = 0.5
    mix = np.diag([0.5, 0, 0, 0.5])
    Z, X = np.diag([1.0, -1.0]), np.array([[0.0, 1.0], [1.0, 0.0]])
    zz, xx = np.kron(Z, Z), np.kron(X, X)
    vals = [np.trace(bell @ zz), np.trace(mix @ zz), np.trace(bell @ xx), np.trace(mix @ xx)]
    record("1.7", "Bell state and mixture: same <ZZ> = 1; <XX> is 1 against 0; coherence 1/2 against 0",
           gap(vals + [bell[0, 3], mix[0, 3]], [1, 1, 1, 0, 0.5, 0]), 1e-15)

    # 1.2: one preserved pairing, different memories.
    def run(gamma, kappa=1.0, d0=0.0, T=20.0, dt=1e-3):
        x = z = 0.0
        x += d0 / 2
        z -= d0 / 2
        ds, ms = [], []
        for k in range(int(T / dt)):
            u = np.sin(0.7 * k * dt)
            dx = -gamma * x - kappa * (x - z) + u
            dz = -gamma * z + kappa * (x - z) + u
            x, z = x + dt * dx, z + dt * dz
            ds.append(x - z)
            ms.append(0.5 * (x + z))
        return np.array(ds), np.array(ms)
    d_pair, m0 = run(0.0)
    d_kick, _ = run(0.5, d0=1.0, T=2.0)
    _, m1 = run(0.5)
    factor = d_kick[1:] / d_kick[:-1]           # one Euler step of d' = -(gamma + 2 kappa) d
    record("1.2", "paired states stay paired; a mismatch decays at gamma + 2 kappa; memory differs by gamma",
           max(np.max(np.abs(d_pair)), np.max(np.abs(factor - (1 - 2.5e-3))),
               0.0 if abs(m0[-1] - m1[-1]) > 0.1 else 1.0), 1e-12,
           memory_gamma0=m0[-1], memory_gamma05=m1[-1])

    # 1.6: minimum change onto a closed linear subspace.
    rng = np.random.default_rng(SEED + 5)
    basis = rng.normal(size=(8, 3))
    q = rng.normal(size=8)
    proj = basis @ np.linalg.lstsq(basis, q, rcond=None)[0]
    Pm = basis @ np.linalg.inv(basis.T @ basis) @ basis.T
    Wn = np.diag(rng.uniform(0.2, 5.0, 8))
    weighted = basis @ np.linalg.solve(basis.T @ Wn @ basis, basis.T @ Wn @ q)
    record("1.6", "smallest change onto a linear subspace is its orthogonal projection; a weighted norm "
           "chooses another", gap(proj, Pm @ q) + (0.0 if gap(weighted, proj) > 1e-3 else 1.0), 1e-12)

    # 1.9: equal pairwise overlaps, different triple overlaps.
    I = np.array([[1, 1, 0, 0, 0], [1, 0, 1, 0, 0], [1, 0, 0, 1, 0]], dtype=float).T   # shared tile + private
    II = np.array([[1, 1, 0, 0, 0], [1, 0, 1, 0, 0], [0, 1, 1, 0, 0]], dtype=float).T  # one tile per pair
    I /= np.sqrt(2)
    II /= np.sqrt(2)
    writes = rng.normal(size=(20, 3))
    lin = max(gap(I.T @ (I @ w), II.T @ (II @ w)) for w in writes)
    quad_I = I[:, 2] @ ((I[:, 0] + I[:, 1]) ** 2)
    quad_II = II[:, 2] @ ((II[:, 0] + II[:, 1]) ** 2)
    record("1.9", "two arrangements with equal pairwise overlaps: a linear interior cannot tell them apart, "
           "a squaring interior can", gap(I.T @ I, II.T @ II) + lin + (0.0 if abs(quad_I - quad_II) > 0.1 else 1.0),
           1e-15, triple_I=quad_I, triple_II=quad_II)

    # 2.7: a better forecast can have more entropy.
    def H(p):
        return -(p * np.log2(p) + (1 - p) * np.log2(1 - p))
    record("2.7", "p moves 0.1 to 0.2 on a strike: squared error falls 0.81 to 0.64, entropy rises",
           gap([(1 - 0.1) ** 2, (1 - 0.2) ** 2], [0.81, 0.64]) + (0.0 if H(0.2) > H(0.1) else 1.0), 1e-15,
           entropy_before=H(0.1), entropy_after=H(0.2))

    # 2.2: what the return tells a writer.
    y = (rng.random(400_000) < 0.75).astype(float)
    record("2.2", "with the field already at p* = 0.75, E[y - p_t] is 0 but E[y - p_0] stays 0.15 "
           "(and one strike leaves 0.25 against 0.40)",
           max(abs(np.mean(y - 0.75)), abs(np.mean(y - 0.60) - 0.15), abs((1 - 0.75) - 0.25),
               abs((1 - 0.60) - 0.40)), 3e-3)


# ======================================================================= F. the record it cites

CITED = [
    ("lab/PRIOR_RUNS_LEDGER.md", [
        "+0.000145", "+0.000166",
        "+0.000222, +0.000513",
        "0.000375", "[0.000275, 0.000478]", "0.000692", "**0.000318**",
        "0.146671", "0.146959", "0.152160", "262,144", "2,312", "3.11 × 10⁻¹⁵",
        "1.15 × 10⁻¹²",
    ]),
]


def citations():
    missing = []
    for path, needles in CITED:
        text = (ROOT / path).read_text()
        missing += [f"{path}: {n}" for n in needles if n not in text]
    record("2.3", "every umpire figure the second answer cites appears in lab/PRIOR_RUNS_LEDGER.md",
           len(missing), 0, missing=missing)


def main():
    acceptance()
    cells, til = geometry()
    B, _, _ = dynamics(cells, til)
    earlier_loop(B)
    binary(B)
    distinctions()
    citations()
    (HERE / "results.json").write_text(json.dumps({"seed": SEED, "checks": RESULTS}, indent=1) + "\n")
    width = max(len(r["check"]) for r in RESULTS)
    for r in RESULTS:
        mark = "pass" if r["passed"] else "FAIL"
        print(f"{mark}  {r['item']:>4}  {r['check']:<{width}}  {r['error']:.3g} (<= {r['tolerance']:g})")
    failed = [r for r in RESULTS if not r["passed"]]
    print(f"\n{len(RESULTS) - len(failed)}/{len(RESULTS)} checks passed")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
