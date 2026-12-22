"""Track 4, Part A (revised after review, 2026-11-14): candidate agent as a connection on links (U, J).

Candidate mathematics only; nothing here is adopted theory.  Picture: one value at
each fixed place (a choice; the approved text does not say what a fixed place
carries), changed by downhill flow on a mismatch energy; no cone.  The "stand-in
change" below is a declared change of a stand-in gap between two records; it is
NOT the theory's L3 (the normalized signed change in residual volume).
Run:  /Users/will/Developer/obelisk/package/.venv/bin/python -B track4_partA_agents.py
Deterministic (fixed seeds). Standard library, numpy, scipy only.
"""
import os
import sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import time
import numpy as np
from scipy.linalg import expm, eigh
from scipy.optimize import minimize

T0 = time.time()
RESULTS = []


def report(cid, what, ok, detail):
    RESULTS.append(bool(ok))
    print(f"[{cid}] {what}: {'PASS' if ok else 'FAIL'} ({detail})")


def report_neg(cid, what, ok, detail):
    RESULTS.append(bool(ok))
    print(f"[{cid}] {what}: {'CONFIRMED' if ok else 'FAIL'} ({detail})")


# ---------------------------------------------------------------- helpers
def random_connected_graph(n, p, rng):
    edges = set()
    perm = rng.permutation(n)
    for k in range(1, n):  # random spanning tree first, so the graph is connected
        i, j = perm[k], perm[rng.integers(0, k)]
        edges.add((min(i, j), max(i, j)))
    for i in range(n):
        for j in range(i + 1, n):
            if rng.random() < p:
                edges.add((i, j))
    return sorted(edges)


def conn_laplacian(n, edges, U, J):
    """E(psi) = 1/2 sum_links J |psi_i - U_ij psi_j|^2 = 1/2 psi^H L psi. U[e] = U_ij for e=(i,j)."""
    L = np.zeros((n, n), dtype=complex)
    for (i, j), u, w in zip(edges, U, J):
        L[i, i] += w
        L[j, j] += w
        L[i, j] -= w * u
        L[j, i] -= w * np.conj(u)
    return L


def plain_laplacian(n, edges, J):
    L = np.zeros((n, n))
    for (i, j), w in zip(edges, J):
        L[i, i] += w
        L[j, j] += w
        L[i, j] -= w
        L[j, i] -= w
    return L


def energy_direct(psi, edges, U, J):
    return 0.5 * sum(w * abs(psi[i] - u * psi[j]) ** 2 for (i, j), u, w in zip(edges, U, J))


def incidence(n, edges):
    d0 = np.zeros((len(edges), n))
    for e, (i, j) in enumerate(edges):
        d0[e, i] = 1.0
        d0[e, j] = -1.0  # (d0 phi)_e = phi_i - phi_j
    return d0


def triangles_of(n, edges):
    es = set(edges)
    idx = {e: k for k, e in enumerate(edges)}
    tris = []
    for i in range(n):
        for j in range(i + 1, n):
            for k in range(j + 1, n):
                if (i, j) in es and (j, k) in es and (i, k) in es:
                    tris.append((i, j, k))
    d1 = np.zeros((len(tris), len(edges)))
    for t, (i, j, k) in enumerate(tris):
        d1[t, idx[(i, j)]] = 1.0   # circulation i->j->k->i = a_ij + a_jk - a_ik
        d1[t, idx[(j, k)]] = 1.0
        d1[t, idx[(i, k)]] = -1.0
    return tris, d1


# rigid-size (unit) places: psi_i = exp(i theta_i); a_e = phase of U_ij
def xy_energy(th, edges, a, J):
    i = np.array([e[0] for e in edges]); j = np.array([e[1] for e in edges])
    return float(np.sum(J * (1 - np.cos(th[i] - th[j] - a))))


def xy_grad(th, edges, a, J, n):
    i = np.array([e[0] for e in edges]); j = np.array([e[1] for e in edges])
    s = J * np.sin(th[i] - th[j] - a)
    g = np.zeros(n)
    np.add.at(g, i, s)
    np.add.at(g, j, -s)
    return g


def rk4(f, y, dt, steps):
    for _ in range(steps):
        k1 = f(y); k2 = f(y + 0.5 * dt * k1); k3 = f(y + 0.5 * dt * k2); k4 = f(y + dt * k3)
        y = y + dt / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
    return y


def rigid_min(edges, a, J, n, rng, starts=30):
    best = np.inf
    for _ in range(starts):
        x0 = rng.uniform(-np.pi, np.pi, n)
        r = minimize(lambda t: xy_energy(t, edges, a, J), x0,
                     jac=lambda t: xy_grad(t, edges, a, J, n), method="L-BFGS-B",
                     options={"gtol": 1e-12, "ftol": 1e-15, "maxiter": 5000})
        best = min(best, r.fun)
    return best


def wrap(x):
    return (x + np.pi) % (2 * np.pi) - np.pi


print("T4a verification: candidate agent as a connection on links. Candidate mathematics; nothing adopted.")
print()

# ================================================================ G1
rng = np.random.default_rng(20261114)
errs, nulldim_ok, align_err, recov_err, uniq_err, gauge_err = [], True, 0.0, 0.0, 0.0, 0.0
for trial in range(25):
    n = int(rng.integers(4, 10))
    edges = random_connected_graph(n, 0.35, rng)
    m = len(edges)
    J = rng.uniform(0.2, 2.0, m)
    U = np.exp(1j * rng.uniform(-np.pi, np.pi, m))
    psi = rng.normal(size=n) + 1j * rng.normal(size=n)
    L = conn_laplacian(n, edges, U, J)
    errs.append(abs(energy_direct(psi, edges, U, J) - 0.5 * np.real(np.conj(psi) @ L @ psi)))
    # flat connection U_ij = g_i / g_j
    g = np.exp(1j * rng.uniform(-np.pi, np.pi, n))
    Uf = np.array([g[i] / g[j] for (i, j) in edges])
    Lf = conn_laplacian(n, edges, Uf, J)
    w, V = eigh(Lf)
    if not (abs(w[0]) < 1e-10 and w[1] > 1e-6):
        nulldim_ok = False
    v = V[:, 0]
    c = np.vdot(g, v) / n
    align_err = max(align_err, np.linalg.norm(v - c * g))
    # recover g from the links alone: path products along a BFS tree from place 0
    adj = {k: [] for k in range(n)}
    for (i, j), u in zip(edges, Uf):
        adj[i].append((j, np.conj(u)))  # psi_j = U_ji psi_i, U_ji = conj(U_ij)
        adj[j].append((i, u))           # psi_i = U_ij psi_j
    rec = {0: 1.0 + 0j}
    queue = [0]
    while queue:
        a0 = queue.pop(0)
        for b, u in adj[a0]:
            if b not in rec:
                rec[b] = u * rec[a0]
                queue.append(b)
    grec = np.array([rec[k] for k in range(n)])
    recov_err = max(recov_err, np.linalg.norm(grec * g[0] - g))
    # the law (operator L) determines the agent (U, J) uniquely
    Jr = np.array([abs(L[i, j]) for (i, j) in edges])
    Ur = np.array([-L[i, j] / abs(L[i, j]) for (i, j) in edges])
    uniq_err = max(uniq_err, np.max(abs(Jr - J)), np.max(abs(Ur - U)))
    # gauge invariance: psi_i -> h_i psi_i, U_ij -> h_i U_ij conj(h_j)
    h = np.exp(1j * rng.uniform(-np.pi, np.pi, n))
    Uh = np.array([h[i] * u * np.conj(h[j]) for (i, j), u in zip(edges, U)])
    gauge_err = max(gauge_err, abs(energy_direct(h * psi, edges, Uh, J) - energy_direct(psi, edges, U, J)))
report("G1-1", "E(psi) summed link by link equals (1/2) psi^H L_U psi, 25 random graphs", max(errs) < 1e-10,
       f"max abs diff {max(errs):.2e}, tol=1e-10 (rounding only)")
report("G1-2", "flat U = g_i/g_j: kernel of L_U is one complex line, spanned by g", nulldim_ok and align_err < 1e-9,
       f"kernel dim 1 in all 25; max |v - c g| = {align_err:.2e}, tol=1e-9")
report("G1-3", "target g recovered from the link values alone (path products on a tree)", recov_err < 1e-10,
       f"max |g_rec - g| = {recov_err:.2e}, tol=1e-10")
report("G1-4", "the law L_U determines the agent (U, J) one-to-one", uniq_err < 1e-12,
       f"max reconstruction error {uniq_err:.2e}, tol=1e-12")
report("G1-5", "E is unchanged by a change of frames at the places (gauge invariance)", gauge_err < 1e-10,
       f"max abs diff {gauge_err:.2e}, tol=1e-10")
# any nowhere-zero configuration is the target of some flat agent, and any configuration can occur with any agent
psi = rng.normal(size=6) + 1j * rng.normal(size=6)
edges = random_connected_graph(6, 0.4, rng)
gg = psi / abs(psi)
Ug = np.array([gg[i] / gg[j] for (i, j) in edges])
e1 = energy_direct(gg, edges, Ug, np.ones(len(edges)))
Ug2 = Ug * np.exp(1j * 0.7)
e2 = energy_direct(gg, edges, Ug2, np.ones(len(edges)))
report("G1-6", "configuration and agent vary independently: same places, the zero-energy pattern of one agent is off-pattern for another",
       e1 < 1e-12 and e2 > 1e-2, f"E under agent 1 = {e1:.1e}, under agent 2 = {e2:.3f}")

# ================================================================ G2
rng = np.random.default_rng(7)
conj_err, lim_err, bound_viol, rate_rel, rate_low = 0.0, 0.0, 0.0, 0.0, np.inf
scale_ratios = []
for trial in range(20):
    n = int(rng.integers(4, 10))
    edges = random_connected_graph(n, 0.3, rng)
    m = len(edges)
    K = rng.uniform(0.3, 1.0, m)
    g = np.exp(1j * rng.uniform(-np.pi, np.pi, n))
    Uf = np.array([g[i] / g[j] for (i, j) in edges])
    psi0 = rng.normal(size=n) + 1j * rng.normal(size=n)
    rates = []
    for Jscale in (1.0, 0.3):
        J = Jscale * K
        LU = conn_laplacian(n, edges, Uf, J)
        L0 = plain_laplacian(n, edges, J)
        lam2 = np.sort(np.linalg.eigvalsh(L0))[1]
        G = np.diag(g)
        cpar = np.vdot(g, psi0) / n
        d0 = np.linalg.norm(psi0 - cpar * g)
        ts = np.concatenate([np.linspace(0, 6.0 / lam2, 25), [15.0 / lam2, 20.0 / lam2]])
        dists = []
        for t in ts:
            a = expm(-LU * t) @ psi0
            b = G @ (expm(-L0 * t) @ (np.conj(g) * psi0))
            conj_err = max(conj_err, np.linalg.norm(a - b))
            dist = np.linalg.norm(a - cpar * g)
            dists.append(dist)
            bound_viol = max(bound_viol, dist - np.exp(-lam2 * t) * d0 * (1 + 1e-10))
        a_inf = expm(-LU * 60.0 / lam2) @ psi0
        lim_err = max(lim_err, np.linalg.norm(a_inf - cpar * g))
        r = -np.log(dists[-1] / dists[-2]) / (ts[-1] - ts[-2])
        rate_rel = max(rate_rel, abs(r / lam2 - 1))
        rate_low = min(rate_low, r / lam2)
        rates.append(r)
    scale_ratios.append(rates[1] / rates[0])
report("G2-1", "flow with flat U equals the frame change of the flow with trivial connection", conj_err < 1e-9,
       f"max |exp(-L_U t)psi - G exp(-L_0 t) G^H psi| = {conj_err:.2e}, tol=1e-9")
report("G2-2", "every start converges to c g with c = <g, psi0>/N (linear flow; basin = everything)", lim_err < 1e-9,
       f"max error at t = 60/lambda2: {lim_err:.2e}, tol=1e-9")
report("G2-3", "departure from target <= exp(-J lambda2 t) x initial departure, all t sampled", bound_viol <= 0,
       f"max violation {bound_viol:.2e} (must be <= 0)")
report("G2-4", "late-time return rate equals J lambda2 (generic start), and scales with J",
       rate_rel < 1e-2 and rate_low > 1 - 1e-6 and max(abs(np.array(scale_ratios) - 0.3)) < 3e-3,
       f"fit on t in [15, 20]/lambda2: max |rate/(J lambda2) - 1| = {rate_rel:.2e}, tol=1e-2 (tail exp(-(lambda3-lambda2)t)); min rate/(J lambda2) = {rate_low:.6f} (>= 1); "
       f"rate(J=0.3K)/rate(J=K) in [{min(scale_ratios):.4f}, {max(scale_ratios):.4f}], expect 0.3")

# rigid-size places (unit complex values): local return rate, with RK4 step refinement
n = 7
edges = random_connected_graph(n, 0.35, rng)
m = len(edges)
J = rng.uniform(0.5, 1.5, m)
phi = rng.uniform(-np.pi, np.pi, n)
a = np.array([phi[i] - phi[j] for (i, j) in edges])  # flat: gradient part only
lam2 = np.sort(np.linalg.eigvalsh(plain_laplacian(n, edges, J)))[1]
th0 = phi + 1e-4 * rng.normal(size=n)
f = lambda th: -xy_grad(th, edges, a, J, n)


def dep(th):
    w = th - phi
    return np.linalg.norm(w - w.mean())


rr = []
for dt in (0.05, 0.025):
    T1, T2 = 4.0 / lam2, 8.0 / lam2
    y1 = rk4(f, th0.copy(), dt, int(round(T1 / dt)))
    y2 = rk4(f, y1, dt, int(round((T2 - T1) / dt)))
    rr.append(-np.log(dep(y2) / dep(y1)) / (T2 - T1))
report("G2-5", "rigid-size places: local return rate near the target is J lambda2 (RK4, dt and dt/2)",
       abs(rr[1] / lam2 - 1) < 2e-2 and abs(rr[0] - rr[1]) < 1e-6,
       f"lambda2={lam2:.5f}, rate(dt=.05)={rr[0]:.6f}, rate(dt=.025)={rr[1]:.6f}, tol 2e-2 rel (mode tail), 1e-6 between steps")
# negative: with rigid size the target does not attract everything
N = 8
edges_r = [(k, k + 1) for k in range(N - 1)] + [(0, N - 1)]
ring_a = np.zeros(N)
th_tw = -2 * np.pi * 1 * np.arange(N) / N
# put ring edges in (k, k+1) orientation for the twisted state: edge (0, N-1) means th0 - th_{N-1}
gnorm = np.linalg.norm(xy_grad(th_tw, edges_r, ring_a, np.ones(N), N))
pert = rk4(lambda t: -xy_grad(t, edges_r, ring_a, np.ones(N), N), th_tw + 0.05 * rng.normal(size=N), 0.05, 4000)
qend = np.sum(wrap(pert[:-1] - pert[1:]) ) + wrap(pert[-1] - pert[0])
report_neg("G2-6-NEG", "claim 'with rigid-size places the zero-energy set attracts every start' is false: a twisted ring state "
           "(N=8, winding 1) is a resting state outside the zero-energy set and a perturbed copy returns to it (whether it is 'off the target' is a point of meaning)",
           gnorm < 1e-12 and abs(abs(qend) / (2 * np.pi) - 1) < 1e-9,
           f"|grad| at twisted state = {gnorm:.1e}; winding after perturbation and relaxation = {qend / (2 * np.pi):.6f}")

# ================================================================ G3
rng = np.random.default_rng(11)
# Z2 model: real values, s_ij = g_i g_j, E = 1/2 sum J (x_i - s_ij x_j)^2 + mu/4 sum (x_i^2 - 1)^2
n = 8
edges = random_connected_graph(n, 0.35, rng)
m = len(edges)
K = rng.uniform(0.4, 1.0, m)
gz = rng.choice([-1.0, 1.0], n)
s = np.array([gz[i] * gz[j] for (i, j) in edges])
mu = 0.8


def z2E(x, J):
    return 0.5 * sum(w * (x[i] - si * x[j]) ** 2 for (i, j), si, w in zip(edges, s, J)) + mu / 4 * np.sum((x ** 2 - 1) ** 2)


def num_hess(F, x, h=1e-4):
    k = len(x); H = np.zeros((k, k))
    for p in range(k):
        for q in range(k):
            e_p = np.zeros(k); e_p[p] = h
            e_q = np.zeros(k); e_q[q] = h
            H[p, q] = (F(x + e_p + e_q) - F(x + e_p - e_q) - F(x - e_p + e_q) + F(x - e_p - e_q)) / (4 * h * h)
    return H


ok = True; dets = []
for x_scale in (1.0, 0.25):
    J = x_scale * K
    Hp = num_hess(lambda x: z2E(x, J), gz)
    Hm = num_hess(lambda x: z2E(x, J), -gz)
    sp, sm = np.linalg.eigvalsh(Hp), np.linalg.eigvalsh(Hm)
    pred = np.sort(np.linalg.eigvalsh(plain_laplacian(n, edges, J))) + 2 * mu
    dets.append((np.max(abs(sp - sm)), np.max(abs(sp - pred))))
    ok = ok and np.max(abs(sp - sm)) < 1e-5 and np.max(abs(sp - pred)) < 1e-5
report("G3-1", "+g and -g: identical stiffness spectra, equal to J lambda_k(L_0) + 2 mu (numeric Hessian of E)", ok,
       f"(max|+g vs -g|, max|vs formula|) = {[(float('%.1e' % u), float('%.1e' % v)) for u, v in dets]}, tol=1e-5 (FD error h^2)")
# J -> 0: the law of change of each place does not involve the target
x0 = rng.normal(size=n)
gz2 = rng.choice([-1.0, 1.0], n)
s2 = np.array([gz2[i] * gz2[j] for (i, j) in edges])


def z2grad(x, J, ss):
    gr = mu * (x ** 3 - x)
    for (i, j), si, w in zip(edges, ss, J):
        d = w * (x[i] - si * x[j])
        gr[i] += d
        gr[j] -= si * d
    return gr


diffs = [np.max(abs(z2grad(x0, xs * K, s) - z2grad(x0, xs * K, s2))) for xs in (1.0, 0.1, 0.01, 0.0)]
report("G3-2", "the target's influence on the law of change is proportional to J and vanishes at J=0 (the target drops out of the law)",
       diffs[3] == 0.0 and abs(diffs[1] / diffs[0] - 0.1) < 1e-12 and abs(diffs[2] / diffs[0] - 0.01) < 1e-12,
       f"max |grad(target g) - grad(target g')| at J = K, .1K, .01K, 0: {[float('%.3e' % d) for d in diffs]}")

# stand-in change (NOT the theory's L3): two unit places, one link, coupling x, gap = E, normaliser E_max = 2x;
# window of length 1; an outside push that cancels the agent imposes the path

def window_L3(x, y, dt):
    if y >= 0:
        ta, tb = np.arccos(1 - 2 * y), 0.0
    else:
        ta, tb = 0.0, np.arccos(1 + 2 * y)
    Tw = 1.0
    th = np.array([0.0, ta])  # theta2 - theta1 = relative angle

    def rhs(state):
        t, t1, t2 = state
        rel = t2 - t1
        target_rel = ta + (tb - ta) * t / Tw
        push = (tb - ta) / Tw + 2 * x * np.sin(target_rel)  # supplied push on place 2 (not the agent)
        return np.array([1.0, x * np.sin(rel), -x * np.sin(rel) + push])

    st = rk4(rhs, np.array([0.0, th[0], th[1]]), dt, int(round(Tw / dt)))
    E = lambda rel: x * (1 - np.cos(rel))
    return (E(ta) - E(st[2] - st[1])) / (2 * x)


worst = 0.0; worst_ref = 0.0
grid = [(xx, yy) for xx in (1.0, 0.6, 0.05) for yy in (-1.0, -0.4, 0.0, 0.3, 1.0)]
for xx, yy in grid:
    l3a = window_L3(xx, yy, 0.01)
    l3b = window_L3(xx, yy, 0.005)
    worst = max(worst, abs(l3b - yy)); worst_ref = max(worst_ref, abs(l3a - l3b))
report("G3-3", "with an outside push that cancels the agent, for each supplied coupling x and target y a window whose stand-in change is y exists (15 grid pairs, RK4)",
       worst < 1e-10 and worst_ref < 1e-10,
       f"max |stand-in change - y| = {worst:.1e}, max change dt->dt/2 = {worst_ref:.1e}, tol=1e-10 (was 1e-3 before review)")


# the same on a graph WITH a loop: triangle with a fixed connection of loop phase Phi (holonomy exp(i Phi) fixed);
# declared stand-in gap = E - E_min, normaliser E_max - E_min; push = path' + grad E(path) cancels the agent
tri3 = [(0, 1), (1, 2), (0, 2)]


def argext(a_, J_, sign, rng_, starts=40):
    best, bx = np.inf, None
    for _ in range(starts):
        r = minimize(lambda t: sign * xy_energy(t, tri3, a_, J_), rng_.uniform(-np.pi, np.pi, 3),
                     jac=lambda t: sign * xy_grad(t, tri3, a_, J_, 3), method="L-BFGS-B",
                     options={"gtol": 1e-13, "ftol": 1e-16, "maxiter": 5000})
        if r.fun < best:
            best, bx = r.fun, r.x
    return sign * best, bx


def window_tri(th_a, th_b, a_, J_, dt):
    def rhs(state):
        t, th = state[0], state[1:]
        path = th_a + (th_b - th_a) * t
        push = (th_b - th_a) + xy_grad(path, tri3, a_, J_, 3)
        return np.concatenate([[1.0], -xy_grad(th, tri3, a_, J_, 3) + push])
    st = rk4(rhs, np.concatenate([[0.0], th_a]), dt, int(round(1.0 / dt)))
    return st[1:]


rng_t = np.random.default_rng(31)
worst_t, worst_tr, hol_t, ok_ext = 0.0, 0.0, [], True
for Phi in (0.5, 2.0, 3.0):
    a_t = np.array([Phi, 0.0, 0.0]); J_t = np.ones(3)
    Emin, xmin = argext(a_t, J_t, 1.0, rng_t)
    Emax, xmax = argext(a_t, J_t, -1.0, rng_t)
    Pr = wrap(Phi); Pp = wrap(Phi + np.pi)
    ok_ext = ok_ext and abs(Emin - 3 * (1 - np.cos(Pr / 3))) < 1e-9 and abs(Emax - (6 - 3 * (1 - np.cos(Pp / 3)))) < 1e-9
    R = Emax - Emin
    gap = lambda th: xy_energy(th, tri3, a_t, J_t) - Emin

    def at_gap(target):
        lo, hi = 0.0, 1.0
        for _ in range(200):
            mid = 0.5 * (lo + hi)
            if gap(xmin + mid * (xmax - xmin)) < target:
                lo = mid
            else:
                hi = mid
        return xmin + 0.5 * (lo + hi) * (xmax - xmin)
    for yy in (-1.0, -0.4, 0.0, 0.3, 1.0):
        th_a, th_b = (at_gap(yy * R), xmin) if yy >= 0 else (xmin, at_gap(-yy * R))
        ends = [window_tri(th_a, th_b, a_t, J_t, dt) for dt in (0.01, 0.005)]
        vals = [(gap(th_a) - gap(e)) / R for e in ends]
        worst_t = max(worst_t, abs(vals[1] - yy)); worst_tr = max(worst_tr, abs(vals[0] - vals[1]))
    hol_t.append(Phi)
report("G3-6", "on a triangle (a graph with a loop), with the connection and so its loop phase held fixed, the stand-in change takes every value "
       "y in {-1, -0.4, 0, 0.3, 1}, for each of three loop phases: it is not a function of the holonomy",
       ok_ext and worst_t < 1e-10 and worst_tr < 1e-10,
       f"loop phases {hol_t}; E_min, E_max match 3(1-cos(Phi*/3)) and 6-3(1-cos((Phi+pi)*/3)): {ok_ext}; max |stand-in - y| = {worst_t:.1e}, "
       f"dt->dt/2 {worst_tr:.1e}, tol 1e-10")

# pure agent flow, gap = E: L3 >= 0 always
viol = 0.0
for trial in range(10):
    n = int(rng.integers(4, 9)); edges = random_connected_graph(n, 0.4, rng); m = len(edges)
    Jr = rng.uniform(0.3, 1.0, m); ar = rng.uniform(-np.pi, np.pi, m)
    th = rng.uniform(-np.pi, np.pi, n)
    Eprev = xy_energy(th, edges, ar, Jr)
    for k in range(40):
        th = rk4(lambda t: -xy_grad(t, edges, ar, Jr, n), th, 0.02, 10)
        Ec = xy_energy(th, edges, ar, Jr)
        viol = max(viol, Ec - Eprev); Eprev = Ec
report("G3-4", "under the agent's own flow alone the energy gap never rises (so the stand-in change is >= 0 with gap = E)", viol <= 1e-12,
       f"max rise between records {viol:.1e} over 10 random agents x 40 records, tol=1e-12")

# pure agent flow, gap = summed squared departure: can rise -> L3 < 0 with nothing else acting
found = None
srch = np.random.default_rng(1)
for trial in range(400):
    n = int(srch.integers(3, 8))
    A = (srch.random((n, n)) < 0.5).astype(float); A = np.triu(A, 1)
    for i in range(n - 1):
        A[i, i + 1] = 1
    th = srch.uniform(-np.pi, np.pi, n)
    edges_s = [(i, j) for i in range(n) for j in range(i + 1, n) if A[i, j] > 0]
    y = th.copy(); R0 = abs(np.exp(1j * y).sum()); Rmin = R0
    for k in range(3000):  # cheap Euler screen only; the claim is verified with RK4 below
        y = y - 0.01 * xy_grad(y, edges_s, np.zeros(len(edges_s)), np.ones(len(edges_s)), n)
        Rmin = min(Rmin, abs(np.exp(1j * y).sum()))
    if R0 - Rmin > 0.3:
        found = (n, edges_s, th.copy()); break
n, edges_s, th_s = found
m = len(edges_s)
G2gap = lambda th: 2 * n - 2 * abs(np.exp(1j * th).sum())
y = th_s.copy(); fz = lambda t: -xy_grad(t, edges_s, np.zeros(m), np.ones(m), n)
recs = [y.copy()]
for k in range(300):
    y = rk4(fz, y, 0.01, 10); recs.append(y.copy())
gaps = np.array([G2gap(r) for r in recs])
imax = None; rise = 0
for p in range(len(gaps)):
    q = p + int(np.argmax(gaps[p:]))
    if gaps[q] - gaps[p] > rise:
        rise = gaps[q] - gaps[p]; imax = (p, q)
# refine
y2 = th_s.copy(); recs2 = [y2.copy()]
for k in range(300):
    y2 = rk4(fz, y2, 0.005, 20); recs2.append(y2.copy())
gaps2 = np.array([G2gap(r) for r in recs2])
L3a = (gaps[imax[0]] - gaps[imax[1]]) / (2 * n)
L3b = (gaps2[imax[0]] - gaps2[imax[1]]) / (2 * n)
E_a = xy_energy(recs[imax[0]], edges_s, np.zeros(m), np.ones(m)); E_b = xy_energy(recs[imax[1]], edges_s, np.zeros(m), np.ones(m))
report("G3-5", "under the agent's own flow alone the summed-departure gap CAN rise (stand-in change < 0 with gap = departure)",
       L3b < -0.01 and abs(L3a - L3b) < 1e-8 and E_b < E_a,
       f"N={n}, {m} links, window records {imax}: stand-in change (departure) = {L3b:.4f} (dt/2: diff {abs(L3a - L3b):.1e}); "
       f"same window, E falls {E_a:.4f} -> {E_b:.4f}")

# ================================================================ G4
rng = np.random.default_rng(3)
n = 8
edges = random_connected_graph(n, 0.45, rng)
m = len(edges)
tris, d1 = triangles_of(n, edges)
d0 = incidence(n, edges)
a = rng.uniform(-np.pi, np.pi, m)
grad = d0 @ np.linalg.lstsq(d0, a, rcond=None)[0]
curl = d1.T @ np.linalg.lstsq(d1.T, a, rcond=None)[0]
harm = a - grad - curl
r0 = np.linalg.matrix_rank(d0); r1 = np.linalg.matrix_rank(d1)
beta1 = m - r0 - r1
orth = max(abs(grad @ curl), abs(grad @ harm), abs(curl @ harm))
harm_ok = np.max(abs(d0.T @ harm)) < 1e-10 and np.max(abs(d1 @ harm)) < 1e-10
report("G4-1", "Hodge split of the link phases: gradient + curl + harmonic, mutually orthogonal, d1 d0 = 0",
       np.max(abs(d1 @ d0)) == 0 and orth < 1e-10 and harm_ok,
       f"{n} places, {m} links, {len(tris)} filled triangles, harmonic dimension {beta1}; max cross inner product {orth:.1e}")
phi_fit = np.linalg.lstsq(d0, a, rcond=None)[0]
a2 = a - d0 @ phi_fit
U = np.exp(1j * a); U2 = np.exp(1j * a2)
J = rng.uniform(0.5, 1.5, m)
sp1 = np.linalg.eigvalsh(conn_laplacian(n, edges, U, J)); sp2 = np.linalg.eigvalsh(conn_laplacian(n, edges, U2, J))
hol1 = np.exp(1j * d1 @ a); hol2 = np.exp(1j * d1 @ a2)
grad2 = np.linalg.norm(d0 @ np.linalg.lstsq(d0, a2, rcond=None)[0])
report("G4-2", "removing the gradient part by a change of frames leaves spectrum (all energies) and loop phases unchanged",
       np.max(abs(sp1 - sp2)) < 1e-10 and np.max(abs(hol1 - hol2)) < 1e-12 and grad2 < 1e-10,
       f"spectrum diff {np.max(abs(sp1 - sp2)):.1e}, holonomy diff {np.max(abs(hol1 - hol2)):.1e}, residual gradient {grad2:.1e}")
# gradient part alone is the target pattern
Ug = np.exp(1j * grad)
w, V = eigh(conn_laplacian(n, edges, Ug, J))
gpat = np.exp(1j * phi_fit)
v = V[:, 0]; cc = np.vdot(gpat, v) / n
report("G4-3", "a connection with only a gradient part is flat, and its target is exp(i phi) of that gradient",
       abs(w[0]) < 1e-10 and np.linalg.norm(v - cc * gpat) < 1e-9,
       f"lambda_min = {w[0]:.1e}, |v - c exp(i phi)| = {np.linalg.norm(v - cc * gpat):.1e}")
# least energy zero iff every loop phase is 0 mod 2 pi; literal 'curl and harmonic parts vanish' is false
flat_ok, nonflat_ok, ch_norms = True, True, []
for trial in range(20):
    nint = rng.integers(-2, 3, m)
    af = d0 @ rng.uniform(-3, 3, n) + 2 * np.pi * nint
    lam = np.linalg.eigvalsh(conn_laplacian(n, edges, np.exp(1j * af), J))[0]
    chf = af - d0 @ np.linalg.lstsq(d0, af, rcond=None)[0]
    ch_norms.append(np.linalg.norm(chf))
    flat_ok = flat_ok and abs(lam) < 1e-9
    ag = rng.uniform(-np.pi, np.pi, m)
    lamg = np.linalg.eigvalsh(conn_laplacian(n, edges, np.exp(1j * ag), J))[0]
    nonflat_ok = nonflat_ok and lamg > 1e-6
report("G4-4", "least energy (lowest eigenvalue) is zero for 20 random flat connections and positive for 20 generic ones",
       flat_ok and nonflat_ok, f"flat: all |lambda_min| < 1e-9; generic: all lambda_min > 1e-6")
tri = [(0, 1), (1, 2), (0, 2)]
at = np.array([2 * np.pi / 3, 2 * np.pi / 3, -2 * np.pi / 3])  # circulation 0->1->2->0 = 2 pi
d0t = incidence(3, tri)
ch = at - d0t @ np.linalg.lstsq(d0t, at, rcond=None)[0]
lamt = np.linalg.eigvalsh(conn_laplacian(3, tri, np.exp(1j * at), np.ones(3)))[0]
report_neg("G4-5-NEG", "claim 'least energy is zero exactly when the curl and harmonic parts vanish' is false as stated "
           "(true only mod 2 pi): triangle with 2pi/3 on each link",
           np.linalg.norm(ch) > 3 and abs(lamt) < 1e-12 and min(ch_norms) > 1,
           f"curl+harmonic norm {np.linalg.norm(ch):.4f} (nonzero), lambda_min = {lamt:.1e}; random flat cases: "
           f"curl+harmonic norms >= {min(ch_norms):.2f}")
# triangle exact least energy
worst_lin, worst_rig = 0.0, 0.0
for Phi in (0.3, 1.0, 2.0, np.pi, 4.0, 5.5, -2.5, 7.0):
    Jt = 1.7
    a_t = np.array([Phi, 0.0, 0.0])  # all of the loop phase on one link; circulation = a01 + a12 - a02 = Phi
    pred_lin = 2 * Jt * (1 - max(np.cos((Phi + 2 * np.pi * k) / 3) for k in range(3)))
    lam = np.linalg.eigvalsh(conn_laplacian(3, tri, np.exp(1j * a_t), Jt * np.ones(3)))[0]
    worst_lin = max(worst_lin, abs(lam - pred_lin))
    emin = rigid_min(tri, a_t, Jt * np.ones(3), 3, rng, starts=20)
    worst_rig = max(worst_rig, abs(emin - 1.5 * pred_lin))
report("G4-6", "triangle, equal couplings J, loop phase Phi: lowest eigenvalue 2J(1-cos(Phi*/3)) and least unit-size energy "
       "3J(1-cos(Phi*/3)), Phi* = Phi reduced to (-pi, pi]", worst_lin < 1e-10 and worst_rig < 1e-8,
       f"8 values of Phi incl. >pi; max error eigen {worst_lin:.1e}, unit-size minimisation {worst_rig:.1e}, tol 1e-8")
# identity with the chat's C
ident, ratios = 0.0, []
for Phi in (0.05, 0.1, 0.2, 0.4, 1.0, 2.0, 3.0):
    Ut = np.exp(1j * np.array([Phi / 2, Phi / 3, -Phi / 6]))  # U01 U12 U20 = exp(i Phi)
    C = 1 - np.real(Ut[0] * Ut[1] * np.conj(Ut[2]))
    emin = rigid_min(tri, np.angle(Ut), np.ones(3), 3, rng, starts=20)
    u = 1 - emin / 3
    ident = max(ident, abs(C - (1 - u) * (1 + 2 * u) ** 2))
    ratios.append(emin / (C / 3))
report("G4-7", "C = 1 - Re(U01 U12 U20) equals (1-u)(1+2u)^2 with u = 1 - E_min/(3J); E_min/(J C/3) -> 1 as Phi -> 0",
       ident < 1e-8 and abs(ratios[0] - 1) < 1e-3 and abs(ratios[0] - 1) < abs(ratios[1] - 1) < abs(ratios[2] - 1),
       f"identity error {ident:.1e}; ratio at Phi=0.05,0.1,0.2,0.4,1,2,3: {[round(float(r), 6) for r in ratios]} (error ~ Phi^2)")
# general lower bound from edge-disjoint loops; one function serves G4-8 and the tight case G4-8b
def loop_bound(loops):
    """loops: list of (Jmin, length, loop phase); bound = sum Jmin * len * (1 - cos(Phi*/len))."""
    return sum(Jm_ * ell_ * (1 - np.cos(wrap(ph_) / ell_)) for Jm_, ell_, ph_ in loops)


viol, tight = 0.0, []
for trial in range(15):
    n = 9
    cycles, used = [], set()
    while len(cycles) < 3:
        ell = int(rng.integers(3, 6))
        nodes = list(rng.choice(n, ell, replace=False))
        cyc = [(min(nodes[k], nodes[(k + 1) % ell]), max(nodes[k], nodes[(k + 1) % ell])) for k in range(ell)]
        if any(e in used for e in cyc):
            continue
        cycles.append((nodes, cyc)); used.update(cyc)
    edges = sorted(used | set(random_connected_graph(n, 0.1, rng)))
    m = len(edges); idx = {e: k for k, e in enumerate(edges)}
    J = rng.uniform(0.5, 1.5, m); a = rng.uniform(-np.pi, np.pi, m)
    loops = []
    for nodes, cyc in cycles:
        ell = len(nodes); circ = 0.0; Jmin = np.inf
        for k in range(ell):
            i, j = nodes[k], nodes[(k + 1) % ell]
            e = idx[(min(i, j), max(i, j))]
            circ += a[e] if i < j else -a[e]
            Jmin = min(Jmin, J[e])
        loops.append((Jmin, ell, circ))
    bound = loop_bound(loops)
    emin = rigid_min(edges, a, J, n, rng, starts=25)
    viol = max(viol, bound - emin); tight.append(bound / emin)
report("G4-8", "unit-size least energy >= sum over edge-disjoint loops of Jmin*len*(1 - cos(loop phase*/len)), 15 random graphs",
       viol <= 1e-9, f"max (bound - E_min) = {viol:.1e} (must be <= 0); bound/E_min in [{min(tight):.3f}, {max(tight):.3f}]")
# tight case: a single loop of equal couplings, where the bound equals the exact least energy (catches a wrong constant)
tight_err, cases = 0.0, []
for ell in (3, 4, 5, 7):
    for Phi in (0.7, 2.5, -3.0, 5.0):
        Jc = 1.3
        cyc = [(k, k + 1) for k in range(ell - 1)] + [(0, ell - 1)]
        a_c = np.zeros(ell); a_c[0] = Phi          # all of the loop phase on link (0, 1); orientation 0->1->...->ell-1->0
        circ = Phi                                 # (0, ell-1) traversed as ell-1 -> 0 carries -a, here 0
        bnd = loop_bound([(Jc, ell, circ)])
        em = rigid_min(cyc, a_c, Jc * np.ones(ell), ell, rng, starts=25)
        tight_err = max(tight_err, abs(bnd - em)); cases.append(round(float(bnd / em), 9))
report("G4-8b", "the G4-8 bound is attained on a single loop of equal couplings (lengths 3, 4, 5, 7; four loop phases each)",
       tight_err < 1e-8, f"max |bound - E_min| = {tight_err:.1e}, tol 1e-8; bound/E_min = {sorted(set(cases))}")
# the equal-coupling triangle formula does not extend to unequal couplings by a mean or least coupling
Ju = np.array([1.0, 1.0, 0.2]); a_u = np.array([2.0, 0.0, 0.0])
em_u = rigid_min(tri, a_u, Ju, 3, rng, starts=30)
f_mean = 3 * Ju.mean() * (1 - np.cos(2.0 / 3)); f_min = 3 * Ju.min() * (1 - np.cos(2.0 / 3))
report_neg("G4-9-NEG", "claim 'the triangle least energy 3J(1-cos(Phi*/3)) holds for unequal couplings with J the mean or the least coupling' is false (J = 1, 1, 0.2; Phi = 2)",
           abs(em_u - f_mean) > 1e-2 and abs(em_u - f_min) > 1e-2,
           f"E_min = {em_u:.6f}; mean-J formula {f_mean:.6f}; least-J formula {f_min:.6f}")

# ================================================================ G5
N = 13
ring = [(k, k + 1) for k in range(N - 1)] + [(0, N - 1)]
Lring = plain_laplacian(N, ring, np.ones(N))


def ring_E(th, Phi):
    d = th - np.roll(th, -1) - Phi / N
    return float(np.sum(1 - np.cos(d)))


def ring_grad(th, Phi):
    s = np.sin(th - np.roll(th, -1) - Phi / N)
    return s - np.roll(s, 1)


ok = True; maxdev = 0.0; near0 = []; nmis = 0; ntot = 0
for NN in (12, 13, 17, 19):
    LrN = plain_laplacian(NN, [(k, k + 1) for k in range(NN - 1)] + [(0, NN - 1)], np.ones(NN))
    for q in range(NN):
        th = -2 * np.pi * q * np.arange(NN) / NN
        H = num_hess(lambda t: ring_E(t, 0.0), th, h=1e-4)
        cd = np.cos(2 * np.pi * q / NN)
        maxdev = max(maxdev, np.max(abs(H - cd * LrN)))
        ev = np.sort(np.linalg.eigvalsh(H))
        nonzero = ev[np.argsort(abs(ev))][1:]
        stable = np.all(nonzero > 1e-6)
        pred_stable = cd > 1e-12          # cos = 0 (e.g. N=12, q=3) is not a minimum (G5-2); 1e-12 only absorbs cos(pi/2) = 6e-17
        ok = ok and (stable == pred_stable); nmis += int(stable != pred_stable); ntot += 1
        if abs(cd) < 0.2:
            near0.append((NN, q, round(float(cd), 4), bool(stable)))
report("G5-1", "rings N=12, 13, 17, 19: Hessian at twisted state q equals cos(2 pi q/N) x ring Laplacian; stable exactly when cos > 0 "
       "(windings with cos near 0 included)",
       ok and maxdev < 1e-6, f"{ntot - nmis} of {ntot} windings classified correctly; max |H - cos L| = {maxdev:.1e}, tol 1e-6 (FD); "
       f"windings with |cos| < 0.2 (N, q, cos, stable): {near0}")
N8 = 8
th = -2 * np.pi * 2 * np.arange(N8) / N8  # cos(2 pi 2/8) = 0, marginal
eps = np.array([2, -1, -1, 0, 0, 0, 0, 0.0])
eta = np.concatenate([[0.0], -np.cumsum(eps)[:-1]])  # eta_k - eta_{k+1} = eps_k
E8 = lambda t: float(np.sum(1 - np.cos(t - np.roll(t, -1))))
dE = [E8(th + sgn * s * eta) - E8(th) for s in (1e-2, 2e-2) for sgn in (1, -1)]
report("G5-2", "marginal winding (N=8, q=2, cos = 0) is not a minimum: energy falls at third order along one direction",
       min(dE) < 0 and abs(dE[2] / dE[0] - 8) < 0.05,
       f"dE(+s), dE(-s), dE(+2s), dE(-2s) = {[float('%.3e' % x) for x in (dE[0], dE[1], dE[2], dE[3])]}; ratio 2s/s = {dE[2] / dE[0]:.3f} (cubic -> 8)")


def winding(th):
    return int(round(np.sum(wrap(th - np.roll(th, -1))) / (2 * np.pi)))


# the winding reader itself: a twisted state theta_k = c - 2 pi q k/N has winding q (sign included)
rd_ok, rng_w = True, np.random.default_rng(5)
for NN in (7, 13):
    for q in range(-(NN // 2 - 1), NN // 2):
        thq = rng_w.uniform(-np.pi, np.pi) - 2 * np.pi * q * np.arange(NN) / NN + 0.02 * rng_w.normal(size=NN)
        rd_ok = rd_ok and winding(thq) == q
report("G5-0", "winding reader: on twisted states theta_k = c - 2 pi q k/N (plus small noise) it returns q, with its sign (N = 7, 13; every q with |q| < N/2)",
       rd_ok, "all correct" if rd_ok else "a winding was misread")


def cycle(th, Phi_peak, rate, dt, noise_rng, temp=1e-9, table=None, label=""):
    """Phi: 0 -> Phi_peak -> 0 at |dPhi/dt| = rate, downhill flow plus tiny noise (Euler-Maruyama)."""
    T = abs(Phi_peak) / rate
    steps = int(round(T / dt))
    for leg in (0, 1):
        for k in range(steps):
            frac = (k + 1) / steps
            Phi = Phi_peak * (frac if leg == 0 else 1 - frac)
            th = th - dt * ring_grad(th, Phi) + np.sqrt(2 * temp * dt) * noise_rng.normal(size=N)
            if table is not None and (k + 1) % (steps // 12) == 0:
                cur = np.mean(np.sin(th - np.roll(th, -1) - Phi / N))
                table.append((label + ("up" if leg == 0 else "down"), Phi, winding(th), cur))
    # settle at Phi = 0
    for k in range(int(round(200 / dt))):
        th = th - dt * ring_grad(th, 0.0)
    return th


runs = {}
for dt in (0.05, 0.025):
    nrng = np.random.default_rng(99)
    th = np.zeros(N)
    table = [] if dt == 0.05 else None
    r0 = th.copy()
    r1 = cycle(th, 27.0, 0.01, dt, nrng, table=table, label="cycle1 ")
    r2 = cycle(r1, -27.0, 0.01, dt, nrng, table=table, label="cycle2 ")
    runs[dt] = (r0, r1, r2, table)
r0, r1, r2, table = runs[0.05]
q0, q1, q2 = winding(r0), winding(r1), winding(r2)
q1b, q2b = winding(runs[0.025][1]), winding(runs[0.025][2])
print("    loop table (cycle, Phi, winding, mean link current sin(theta_k - theta_k+1 - Phi/N)):")
for lab, Ph, qq, cur in table:
    print(f"      {lab:13s} Phi={Ph:7.2f}  winding={qq:3d}  current={cur:+.4f}")
upq = {round(Ph, 2): qq for lab, Ph, qq, cur in table if lab.startswith("cycle1 up")}
dnq = {round(Ph, 2): qq for lab, Ph, qq, cur in table if lab.startswith("cycle1 down")}
common = sorted(set(upq) & set(dnq))
differ = [p for p in common if upq[p] != dnq[p]]
report("G5-3", "the reported run (N=13, rate 0.01, temperature 1e-9, seed 99): a slow cycle of the shared twist Phi (0 -> 27 -> 0, then 0 -> -27 -> 0) leaves the ring in a new winding; "
       "up and down branches differ (a loop); the particular windings belong to this run (G5-3b)",
       q0 == 0 and q1 != q0 and q2 != q1 and q1 != 0 and q2 != 0 and len(differ) > 0 and (q1b, q2b) == (q1, q2),
       f"windings at the three records Phi=0: {q0}, {q1}, {q2}; dt/2 rerun: {q1b}, {q2b}; "
       f"Phi values with different winding up vs down: {differ}")
grad_end = max(np.linalg.norm(ring_grad(r1, 0)), np.linalg.norm(ring_grad(r2, 0)))
stab = (np.cos(2 * np.pi * q1 / N) > 0) and (np.cos(2 * np.pi * q2 / N) > 0)


def census(th):
    vals = np.exp(1j * th)
    sizes = np.abs(vals)
    ph = np.sort(np.mod(th - th[np.argmin(np.mod(th, 2 * np.pi / N))], 2 * np.pi))
    return sizes, ph


s1, p1 = census(r1); s2, p2 = census(r2)
# compare multisets of values up to one global rotation: sorted phases relative to a common reference
def multiset_dist(tha, thb):
    best = np.inf
    va = np.sort(np.mod(tha, 2 * np.pi))
    for k in range(N):
        rot = np.mod(thb - thb[k] + tha[0], 2 * np.pi)
        vb = np.sort(rot)
        dd = np.abs(np.exp(1j * va)[:, None] - np.exp(1j * vb)[None, :])
        best = min(best, np.max(np.min(dd, axis=1)) + np.max(np.min(dd, axis=0)))
    return best


md12 = multiset_dist(r1, r2)
md01 = multiset_dist(r0, r1)
report("G5-4", "the two later records differ in winding but every place's size is 1 and the multiset of place values agrees "
       "up to one global rotation (N=13 prime)",
       grad_end < 1e-6 and stab and np.max(abs(s1 - 1)) < 1e-12 and np.max(abs(s2 - 1)) < 1e-12 and md12 < 1e-5 and md01 > 0.5,
       f"resting (|grad| {grad_end:.1e}); census distance record1 vs record2 = {md12:.1e}; record0 vs record1 = {md01:.3f} "
       f"(q=0 is visible to a census, as it must be)")
print(f"    winding read on links: record0 {q0}, record1 {q1}, record2 {q2}; per-place values cannot separate record1 from record2")

# soft-size places: size depends on |q|
Jg, mug = 1.0, 4.0
Lr = conn_laplacian(N, [(k, (k + 1) % N) if k < N - 1 else (0, N - 1) for k in range(N)], np.ones(N), Jg * np.ones(N))
sizes = {}
for q in (1, -1, 2):
    psi = np.exp(-1j * 2 * np.pi * q * np.arange(N) / N).astype(complex)
    fpsi = lambda p: -Lr @ p - mug * (np.abs(p) ** 2 - 1) * p
    psi = rk4(fpsi, psi, 0.01, 4000)
    sizes[q] = np.abs(psi)
pred = {q: np.sqrt(1 - (2 * Jg / mug) * (1 - np.cos(2 * np.pi * q / N))) for q in (1, 2)}
err = max(np.max(abs(sizes[1] - pred[1])), np.max(abs(sizes[2] - pred[2])), np.max(abs(sizes[-1] - pred[1])))
report("G5-5", "soft-size places: twisted state size a = sqrt(1 - (2J/mu)(1 - cos(2 pi q/N))), same for q and -q",
       err < 1e-8, f"sizes q=1: {sizes[1][0]:.8f} (pred {pred[1]:.8f}), q=-1: {sizes[-1][0]:.8f}, q=2: {sizes[2][0]:.8f} (pred {pred[2]:.8f}); err {err:.1e}")
report_neg("G5-6-NEG", "claim 'every place's own size is the same before and after' fails for soft-size places when the "
           "winding changes in magnitude", abs(sizes[1][0] - sizes[2][0]) > 1e-3,
           f"size at winding 1 = {sizes[1][0]:.6f}, at winding 2 = {sizes[2][0]:.6f}: a census of sizes sees |q|, not the sign")

# soft sizes: the unit-size stability criterion does not carry over (N=13, J=1, mu=4, winding 3, cos(6 pi/13) = 0.12 > 0)
def soft_rhs(y, NN=13, Jv=1.0, mu_=4.0):
    p_ = y[:NN] + 1j * y[NN:]
    d_ = -Jv * (2 * p_ - np.roll(p_, -1) - np.roll(p_, 1)) - mu_ * (np.abs(p_) ** 2 - 1) * p_
    return np.concatenate([d_.real, d_.imag])


top = {}
for q in (1, 2, 3):
    a_q = np.sqrt(1 - (2 * 1.0 / 4.0) * (1 - np.cos(2 * np.pi * q / 13)))
    ps = a_q * np.exp(-1j * 2 * np.pi * q * np.arange(13) / 13)
    y0 = np.concatenate([ps.real, ps.imag])
    Jm = np.array([(soft_rhs(y0 + 1e-6 * e_) - soft_rhs(y0 - 1e-6 * e_)) / 2e-6 for e_ in np.eye(26)]).T
    ev = np.sort(np.linalg.eigvals(Jm).real)
    top[q] = (float(np.max(np.abs(soft_rhs(y0)))), float(ev[-1]), float(ev[-2]), round(float(a_q ** 2), 6))
report_neg("G5-7-NEG", "claim 'the unit-size stability criterion cos(2 pi q/N) > 0 also decides stability with soft sizes' is false: "
           "at N=13, J=1, mu=4 the winding-3 state rests (a^2 as G5d) but grows along some direction",
           top[3][0] < 1e-12 and top[3][1] > 0.1 and top[1][2] < -1e-3 and top[2][2] < -1e-3,
           f"(|rhs|, largest, second eigenvalue, a^2) by winding: {top} (winding 1 and 2: only the rotation zero mode at 0)")

# robustness of G5-3: other sweep rates, noise, seeds, ring sizes and peaks
def ring_grad_N(th, Phi, NN):
    s_ = np.sin(th - np.roll(th, -1) - Phi / NN)
    return s_ - np.roll(s_, 1)


def cycle_N(th, NN, Phi_peak, rate, dt, rng_, temp):
    steps = int(round(abs(Phi_peak) / rate / dt)); up, dn = {}, {}
    # sample both legs at the same twists Phi = peak * j / 12, j = 1..11 (keyed by j)
    at_up = {int(round(j * steps / 12)): j for j in range(1, 12)}
    at_dn = {steps - int(round(j * steps / 12)): j for j in range(1, 12)}
    for leg in (0, 1):
        for k in range(steps):
            frac = (k + 1) / steps
            Ph = Phi_peak * (frac if leg == 0 else 1 - frac)
            th = th - dt * ring_grad_N(th, Ph, NN) + np.sqrt(2 * temp * dt) * rng_.normal(size=NN)
            if leg == 0 and (k + 1) in at_up:
                up[at_up[k + 1]] = winding(th)
            if leg == 1 and (k + 1) in at_dn:
                dn[at_dn[k + 1]] = winding(th)
    for k in range(int(round(200 / dt))):
        th = th - dt * ring_grad_N(th, 0.0, NN)
    return th, [p_ for p_ in up if p_ in dn and up[p_] != dn[p_]]


rob, rob_ok = [], True
for (NN, peak, rate, temp, seed) in [(13, 27.0, 0.05, 1e-9, 1), (13, 27.0, 0.05, 1e-9, 2), (13, 27.0, 0.02, 1e-9, 1),
                                     (13, 27.0, 0.01, 1e-6, 3), (13, 40.0, 0.02, 1e-9, 1), (7, 27.0, 0.02, 1e-9, 1),
                                     (17, 40.0, 0.02, 1e-9, 1), (20, 40.0, 0.02, 1e-9, 1)]:
    rr_ = np.random.default_rng(seed)
    e1, d1 = cycle_N(np.zeros(NN), NN, peak, rate, 0.05, rr_, temp)
    e2, d2 = cycle_N(e1, NN, -peak, rate, 0.05, rr_, temp)
    w1, w2 = winding(e1), winding(e2)
    thr = NN * np.pi / 2               # winding 0 loses stability where cos(Phi/N) = 0
    rob.append((NN, peak, rate, temp, seed, w1, w2))
    rob_ok = rob_ok and peak > thr + 5 and w1 != 0 and w2 != 0 and len(d1) > 0 and len(d2) > 0 \
        and np.cos(2 * np.pi * w1 / NN) > 0 and np.cos(2 * np.pi * w2 / NN) > 0
distinct = sorted(set((r_[5], r_[6]) for r_ in rob if r_[0] == 13))
report("G5-3b", "every run tried whose peak twist passes the loss-of-stability point of winding 0 by more than 5 ends each cycle at a nonzero, stable winding with "
       "different up and down branches; the windings themselves vary from run to run",
       rob_ok and len(distinct) > 1,
       "runs (N, peak, rate, temperature, seed, winding after cycle 1, after cycle 2): " + "; ".join(str(r_) for r_ in rob)
       + f"; distinct (cycle 1, cycle 2) pairs at N=13: {distinct}")
# a peak that barely passes the threshold: no slip within the sweep (lag)
rr_ = np.random.default_rng(1)
e1, d1 = cycle_N(np.zeros(17), 17, 27.0, 0.02, 0.05, rr_, 1e-9)
print(f"    observation, not a check: N=17, peak 27.0 (threshold {17 * np.pi / 2:.2f}), rate 0.02: winding after cycle 1 = {winding(e1)} (the twist left the stable range too briefly to slip)")

# ---------------------------------------------------------------- summary
p = sum(RESULTS); t = len(RESULTS)
print()
print(f"runtime {time.time() - T0:.1f} s")
print(f"SUMMARY T4a: {p}/{t} checks passed")
sys.exit(0 if p == t else 1)
