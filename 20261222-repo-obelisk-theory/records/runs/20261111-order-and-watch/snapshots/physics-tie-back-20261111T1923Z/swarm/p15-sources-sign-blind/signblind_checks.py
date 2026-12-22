"""Checks for package p15 (sign-blind order quantities). Agent-written, 2026-11-11.

Run:  cd <this folder> && PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python signblind_checks.py

Part A: a toy strip-overlap matrix M in one direction theta (own construction from the
        cast geometry as stated in the shared brief, S3; NOT the S7 matrix itself).
        Checks: Perron vector one-signed, second vector changes sign, linear response
        (I - gM)^-1 blows up as g*lambda1 -> 1, stationary covariance of a noisy linear
        loop equals sigma^2 (I - g^2 M^2)^-1, two-copy overlap.
Part B: textbook identities on small Ising systems by exact enumeration:
        q_EA >= m^2; chi_SG = V<q^2> = (1/V) sum_ij <s_i s_j>^2 for independent copies;
        Mattis gauge: overlap with the hidden pattern equals the ferromagnet's m, plain m
        is reduced by the pattern's mean, q is unchanged.
"""
import itertools
import numpy as np

rng = np.random.default_rng(20261111)
out = []
def say(*a):
    s = " ".join(str(x) for x in a)
    print(s); out.append(s)

# ---------------- Part A ----------------
n = 12
places = []
for i in range(1, n + 1):
    for j in range(1, n + 1):
        r, h = i / n, j / n
        if r + h > 1 + 1e-12:          # strictly outside the cone r < 1 - h
            places.append((r, h))
P = len(places)
lo = np.array([1 - r for r, h in places]); hi = np.array([h for r, h in places])

def overlap_matrix(weight):
    # M_xy = integral over the shared strip of weight(height)
    grid = np.linspace(0, 1, 2001); dz = grid[1] - grid[0]
    mid = 0.5 * (grid[1:] + grid[:-1]); w = weight(mid) * dz
    A = ((mid[None, :] >= lo[:, None]) & (mid[None, :] <= hi[:, None])).astype(float)
    return (A * w[None, :]) @ A.T

for name, wfun in [("plain length", lambda z: np.ones_like(z)),
                   ("area-weighted (1-h)", lambda z: 1 - z)]:
    M = overlap_matrix(wfun)
    lam, V = np.linalg.eigh(M)
    l1, l2 = lam[-1], lam[-2]; v1, v2 = V[:, -1], V[:, -2]
    v1 = v1 * np.sign(v1.sum())
    say(f"[A:{name}] places={P}  lambda1={l1:.4f} lambda2={l2:.4f} ratio={l2/l1:.3f}")
    say(f"   Perron vector min entry={v1.min():.3e} (all >0: {bool((v1 > 0).all())})")
    say(f"   second vector has both signs: {bool((v2 > 1e-12).any() and (v2 < -1e-12).any())}")
    # correlation of second vector with height
    hh = np.array([h for r, h in places])
    say(f"   corr(second vector, height) = {np.corrcoef(v2, hh)[0,1]:+.3f}")
    # linear response of the loop e = g(M e + b): de/db = g (I - gM)^-1
    for frac in [0.5, 0.9, 0.99, 0.999]:
        g = frac / l1
        R = g * np.linalg.inv(np.eye(P) - g * M)
        tot = R.sum() / P
        say(f"   g*lambda1={frac:<6} mean total response={tot:10.4f}  largest response eigen={np.linalg.eigvalsh(R)[-1]:10.4f}  predicted g/(1-g l1)={g/(1-frac):10.4f}")
    # noisy linear loop e_{t+1} = g M e_t + noise; stationary covariance
    g = 0.8 / l1; sig = 0.1
    C_pred = sig**2 * np.linalg.inv(np.eye(P) - (g * M) @ (g * M))
    T = 40000; e = np.zeros(P); acc = np.zeros((P, P)); burn = 500
    for t in range(T + burn):
        e = g * M @ e + sig * rng.standard_normal(P)
        if t >= burn: acc += np.outer(e, e)
    C_emp = acc / T
    rel = np.linalg.norm(C_emp - C_pred) / np.linalg.norm(C_pred)
    say(f"   noisy loop g*l1=0.8: rel. error empirical vs sigma^2(I-g^2M^2)^-1 = {rel:.3f}")
    # projection of fluctuations on mode 1 vs mode 2 (variance ratio)
    var1 = v1 @ C_pred @ v1; var2 = v2 @ C_pred @ v2
    say(f"   stationary variance along mode1={var1:.4f}, mode2={var2:.4f} (pred {sig**2/(1-0.64):.4f}, {sig**2/(1-(0.8*l2/l1)**2):.4f})")
    # two copies with independent noise and a common drive b: time-averaged overlap
    b = 0.05 * rng.standard_normal(P)   # a drive with mixed signs
    for bscale in [0.0, 1.0]:
        e1 = np.zeros(P); e2 = np.zeros(P); m1 = np.zeros(P); m2 = np.zeros(P); TT = 20000
        for t in range(TT + burn):
            e1 = g * (M @ e1 + bscale * b / g) + sig * rng.standard_normal(P)
            e2 = g * (M @ e2 + bscale * b / g) + sig * rng.standard_normal(P)
            if t >= burn: m1 += e1; m2 += e2
        m1 /= TT; m2 /= TT
        say(f"   drive scale {bscale}: mean deviation m={np.mean(m1):+.4f}, two-copy q=mean(m1*m2)={np.mean(m1*m2):.5f}, predicted q from steady response={np.mean((np.linalg.solve(np.eye(P)-g*M, bscale*b))**2):.5f}")

# ---------------- Part B ----------------
def enum_ring(N, J, hvec, beta):
    states = np.array(list(itertools.product([-1, 1], repeat=N)))
    E = -np.sum(J * states * np.roll(states, -1, axis=1), axis=1) - states @ hvec
    w = np.exp(-beta * (E - E.min())); w /= w.sum()
    mi = w @ states                                  # <s_i>
    Cij = (states * w[:, None]).T @ states           # <s_i s_j>
    return states, w, mi, Cij

N = 10; beta = 0.7
# random-sign local field (a 'reference' with mixed sides), no coupling sign disorder
hvec = 0.4 * rng.choice([-1, 1], size=N)
states, w, mi, Cij = enum_ring(N, np.ones(N), hvec, beta)
m = mi.mean(); qEA = np.mean(mi**2)
say(f"[B] ring N={N}, ferro J=1, random-sign field |h|=0.4: m={m:+.4f}  q_EA={qEA:.4f}  q_EA>=m^2: {qEA >= m**2}")
# chi_SG identity with two independent copies
qvals = (states @ states.T) / N                      # q for each pair of configurations
Vq2 = N * (w @ (qvals**2) @ w)
rhs = np.sum(Cij**2) / N
say(f"[B] V<q^2> over two independent copies = {Vq2:.6f};  (1/V) sum_ij <s_i s_j>^2 = {rhs:.6f}")
# Mattis gauge: J_ij = xi_i xi_j, zero field, compare to pure ferromagnet with field eps along pattern
xi = rng.choice([-1, 1], size=N); eps = 0.3
_, _, mi_F, C_F = enum_ring(N, np.ones(N), eps * np.ones(N), beta)
Jm = xi * np.roll(xi, -1)
_, _, mi_M, C_M = enum_ring(N, Jm, eps * xi, beta)
say(f"[B] Mattis: ferro m0={mi_F.mean():.6f}; Mattis overlap with pattern mean(xi_i<s_i>)={np.mean(xi*mi_M):.6f};"
    f" plain m={mi_M.mean():+.6f}; m0*mean(xi)={mi_F.mean()*xi.mean():+.6f}")
say(f"[B] Mattis q_EA={np.mean(mi_M**2):.6f} vs ferro q_EA={np.mean(mi_F**2):.6f};  sum<s_is_j>^2 equal: {np.allclose(np.sum(C_M**2), np.sum(C_F**2))}")
# zero field, finite ring: every <s_i>=0 (symmetry), yet sum <s_i s_j>^2 > N  (the order shows only in two-point/two-copy form)
_, _, mi0, C0 = enum_ring(N, Jm, np.zeros(N), 1.5)
say(f"[B] Mattis zero field beta=1.5: max|<s_i>|={np.abs(mi0).max():.2e}, chi_SG=(1/V)sum<s_is_j>^2={np.sum(C0**2)/N:.4f} (paramagnet-at-infinite-T value 1)")
open("signblind_checks.out", "w").write("\n".join(out) + "\n")
