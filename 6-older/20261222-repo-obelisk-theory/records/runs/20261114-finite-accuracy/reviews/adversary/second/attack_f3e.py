"""Adversary, second look, tracker #226 (third part).  Attacks on F3 (e).

 1. Step 1 (the variation bound V_x <= 1 + sqrt(pi(O)/pi_0) <= 1 + pi_0^(-1/2)) on slow-mixing chains of my own:
    an inside that carries amounts away, a surface row with a tiny share at rest, both readings, every start.
 2. Step 2: the identity "amount = pi(O) + (1/2pi) int D_x e^{lambda t}" and |D_x(theta)| <= (V_x + 1)/|sin(theta/2)|,
    on the same chains.
 3. The value of Gamma: the stated formula (V+1)(1 + ln(J/(V+1))) is (1/2pi) int min(J, pi(V+1)/|theta|) only when
    J >= V + 1.  Below that the true value is J and the formula is smaller (or negative).  When does that happen?
 4. The size of the guarantee: where 4r + 1 falls below K (the claim "about 10^11 depths"), and how r grows for laws
    whose pi_0 shrinks with n (no net transport: pi_0 = 1/(2N+1); transport away: pi_0 exponentially small).

Floating point.  Run:  python -B attack_f3e.py
"""
import math
import os
import sys

import numpy as np

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..', 'VERIFICATION'))
from finite import chain, readings  # noqa: E402


def variation_table(W, h, R2, maxsteps=400000, tol=1e-14):
    n = W.shape[0]
    P = np.eye(n) + W / R2
    w, V = np.linalg.eig(W)
    pi = np.real(V[:, np.argmin(np.abs(w))])
    pi = pi / pi.sum()
    share = float(h @ pi)
    y = h.copy()
    var = np.zeros(n)
    ys = [y - share]
    for j in range(maxsteps):
        y2 = y @ P
        var += np.abs(y2 - y)
        y = y2
        if j < 3000:
            ys.append(y - share)
        if np.max(np.abs(y - share)) < tol:
            break
    return pi, share, var, np.array(ys), j


def attack1_2():
    cases = {
        'inside carries away (inside toward 0.3, away 1.0), outside toward 2, away 1': (8, 2.0, 1.0, 0.3, 1.0, 1.0, 1.0),
        'tiny surface share (surface row leaves at 50 to each side)': (8, 2.0, 1.0, 2.0, 1.0, 50.0, 50.0),
        'both: inside carries away, surface leaves fast': (6, 2.0, 1.0, 0.4, 1.0, 20.0, 20.0),
        'no net transport, N = 12': (12, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0),
        'transport away on both sides (toward 1, away 1.6), N = 7': (7, 1.0, 1.6, 1.0, 1.6, 1.0, 1.0),
    }
    for name, (N, to, ao, ti, ai, so, si) in cases.items():
        W = chain(N, to, ao, ti, ai, so, si)
        R2 = 2 * float(np.max(-np.diag(W)))
        out = []
        for side, h in zip(('outside', 'inside'), readings(N)):
            pi, share, var, ys, steps = variation_table(W, h, R2)
            cap = 1 + math.sqrt(share / pi[N])
            # step 2: |D_x(theta)| |sin(theta/2)| <= V_x + |d_{J-1}| for the truncation at J = 3000
            d = ys
            th = np.linspace(-math.pi, math.pi, 1001)[1:-1]
            D = np.exp(-1j * np.outer(th, np.arange(d.shape[0]))) @ d
            ratio = float(np.max(np.abs(D) * np.abs(np.sin(th / 2))[:, None] / (var[None, :] + 1.0)))
            out.append(f"{side}: max variation {var.max():.3f} <= 1 + sqrt(share/pi0) = {cap:.3f} "
                       f"[{'ok' if var.max() <= cap + 1e-9 else 'VIOLATED'}]; max |D| |sin| / (V+1) = {ratio:.3f} "
                       f"[{'ok' if ratio <= 1 + 1e-9 else 'VIOLATED'}]; pi0 = {pi[N]:.2e}; steps {steps}")
        print(f"1-2. {name}:\n      " + "\n      ".join(out))


def gamma_true(J, V):
    th0 = math.pi * (V + 1) / J
    if th0 >= math.pi:
        return float(J)
    return (V + 1) * (1 + math.log(J / (V + 1)))


def gamma_stated(J, V):
    return (V + 1) * (1 + math.log(J / (V + 1)))


def attack3():
    print("3. Gamma: the stated formula against (1/2pi) int min(J, pi(V+1)/|theta|), at accuracy 5 per cent")
    for pi0, RT2 in ((0.3, 0.0), (0.3, 0.5), (0.05, 0.0), (0.05, 2.0), (0.01, 0.0), (0.01, 2.0), (0.01, 5.0), (1e-3, 10.0)):
        V = 1 + pi0 ** -0.5
        J = math.ceil(math.e * RT2 + math.log(2 / 0.05))
        gs, gt = gamma_stated(J, V), gamma_true(J, V)
        flag = 'ok' if abs(gs - gt) < 1e-12 else ('stated < true: the r bound is not what the proof gives' if gs < gt else 'stated > true')
        print(f"   pi0 = {pi0:g}, R2 T = {RT2:g}: J = {J}, V + 1 = {V + 1:.2f}; stated Gamma {gs:.3f}, true {gt:.3f}  [{flag}]")


def r_bound(K, RT2, eps, pi0, gamma=gamma_stated):
    V = 1 + pi0 ** -0.5
    J = math.ceil(math.e * RT2 + math.log(2 / eps))
    G = gamma(J, V)
    r = math.floor(32 * G ** 2 * math.log(4 * K * (8 * RT2 * (G + 1) / eps + 2)) / eps ** 2) + 1
    return 4 * r + 1


def attack4():
    print("4. Where the guaranteed size 4r + 1 falls below K (5 per cent, R2 T = 6K, pi0 = 0.3, as in the claim)")
    lo, hi = 10, 60
    first = next(e for e in range(10, 80) if r_bound(2 ** e, 6.0 * 2 ** e, 0.05, 0.3) < 2 ** e)
    print(f"   first power of two: K = 2^{first} = {2 ** first:.3g} depths (size {r_bound(2 ** first, 6.0 * 2 ** first, 0.05, 0.3):.3g});"
          f" at 2^{first - 1}: size {r_bound(2 ** (first - 1), 6.0 * 2 ** (first - 1), 0.05, 0.3):.3g}")
    # refine to a decimal
    Ks = [10 ** (x / 10) for x in range(100, 140)]
    k1 = next(K for K in Ks if r_bound(int(K), 6.0 * K, 0.05, 0.3) < K)
    print(f"   finer: first K of the form 10^(x/10) with size < K: {k1:.3g}")
    print("   growth of the guarantee when pi0 depends on n (horizon R2 T = 6K, 5 per cent; Gamma = the true integral, since the stated formula is negative for transport away at N = 30, J < V + 1):")
    for N in (10, 30, 100, 300, 1000, 10 ** 4, 10 ** 6):
        K = 2 * N + 1
        s_fix = r_bound(K, 6.0 * K, 0.05, 1 / 3)
        s_flat = r_bound(K, 6.0 * K, 0.05, 1.0 / K, gamma=gamma_true)                      # no net transport, all rates 1: pi0 = 1/(2N+1)
        s_away = r_bound(K, 6.0 * K, 0.05, 2.0 ** (-N), gamma=gamma_true) if N <= 400 else float('inf')     # transport away (toward 1, away 2): pi0 ~ 2^-N
        print(f"   N = {N:>7}: K = {K:.3g}; pi0 = 1/3: {s_fix:.3g} ({s_fix / K:.2g} K); pi0 = 1/K (no net transport): "
              f"{s_flat:.3g} ({s_flat / K:.2g} K); pi0 = 2^-N (transport away): {s_away:.3g}")


if __name__ == '__main__':
    attack1_2()
    attack3()
    attack4()
