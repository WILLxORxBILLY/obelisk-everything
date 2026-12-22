"""Reviewer's attack on Theorem 1 (b) (time-integrated form), THEOREM.md lines 74-76 and 166-170.

The proof of (b) integrates the Cauchy-Schwarz step of (1.1), whose predictor uses the cut count at the block
START, C_alpha(j), and W_j = C_alpha(j) - C_j (particles in [alpha(j), j)). Then
    sum_j tau_j Var W_j <= sum_i tau(B_i minus its START) * chi(B_i minus its TOP),
not tau(B_i^-) chi(B_i^-) as written. The greedy rule on a = lam*tau + chi/lam controls only a(B^-), so a block whose
TOP carries a large tau (and a large chi) is not controlled.

Counterexample (exact, product Binomial law, conditional expectation as decoder, no approximation except the
trapezoid rule in time): a birth-death column on depths 0..N with O = {d >= c} (relabel d -> d-c+1 to get
O = {d >= 1}; (Ord+) holds), the #226 rates toward 2 / away 1, a SHORT horizon T (so y_t ~ 1{d >= c}), a heavy
pooled variance at depth c and a light variance below it.

M = block counts (the statistic of (1.1), lines 53-56): violates tau(V) X / r.
M = cut counts at the block TOPS: satisfies it (this is what scripts/check_one_over_r.py actually tests).
Run: python -I attack_b_counterexample.py
"""
import os
import sys
import numpy as np
from scipy.linalg import expm
from scipy.stats import binom

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "scripts"))
from common import greedy_blocks  # noqa: E402
from check_theorem1_exact import cond_var_block, uncond_var  # noqa: E402  (exact DP, reused)


def column_general(N, a, b, s0):
    W = np.zeros((N + 1, N + 1))
    W[1, 0] += s0; W[0, 0] -= s0
    for m in range(1, N + 1):
        W[m - 1, m] += a; W[m, m] -= a
        if m < N:
            W[m + 1, m] += b; W[m, m] -= b
    return W


def evar_blocks(y, dists, blocks):
    return sum(cond_var_block(y[s:b + 1], dists[s:b + 1]) for (s, b) in blocks)


def evar_topcuts(y, dists, tops):
    tops = sorted(tops)
    ev = uncond_var(y[:tops[0]], dists[:tops[0]])
    bounds = tops + [len(y)]
    for i in range(len(tops)):
        ev += cond_var_block(y[bounds[i]:bounds[i + 1]], dists[bounds[i]:bounds[i + 1]])
    return ev


def run(N, c, T, nu, rho, r, label, steps=200):
    W = column_general(N, 2.0, 1.0, 1.0)
    obs = np.zeros(N + 1); obs[c:] = 1.0
    ts = np.linspace(0, T, steps + 1)
    E = expm(W * (T / steps))
    Ys = [obs.copy()]
    for _ in range(steps):
        Ys.append(Ys[-1] @ E)
    Ys = np.array(Ys)                                    # Ys[i, d] = y_{t_i}(d)
    mono = float(np.min(np.diff(Ys, axis=1)))
    wt = np.full(steps + 1, T / steps); wt[0] = wt[-1] = T / steps / 2
    # increments w_{t,j} and tau_j
    w = np.empty_like(Ys); w[:, 0] = Ys[:, 0]; w[:, 1:] = Ys[:, 1:] - Ys[:, :-1]
    tau = wt @ w
    tauV = float(wt @ Ys[:, -1])
    dists = [binom.pmf(np.arange(nu[d] + 1), nu[d], rho[d]) for d in range(N + 1)]
    chi = np.array([nu[d] * rho[d] * (1 - rho[d]) for d in range(N + 1)])
    X = float(chi.sum())
    lam = np.sqrt(X / tauV)
    a = lam * tau + chi / lam
    blocks = greedy_blocks(a, r)
    tops = [b for (_, b) in blocks]
    ev_b = np.array([evar_blocks(Ys[i], dists, blocks) for i in range(steps + 1)])
    ev_t = np.array([evar_topcuts(Ys[i], dists, tops) for i in range(steps + 1)])
    int_b, int_t = float(wt @ ev_b), float(wt @ ev_t)
    bound = tauV * X / r
    print(f"{label}: N={N}, O={{d>={c}}}, T={T}, r={r}; min diff of y_t in depth {mono:.1e} (order kept)")
    print(f"   X={X:.4f}, tau(V)={tauV:.5f}, greedy blocks on (tau,chi): {blocks}")
    print(f"   E int_0^T Var(m_t | block counts) dt = {int_b:.6f}")
    print(f"   E int_0^T Var(m_t | top cut counts) dt = {int_t:.6f}")
    print(f"   claimed bound tau(V) X / r            = {bound:.6f}")
    print(f"   ratio (block counts) = {int_b / bound:.3f}   ratio (top cuts) = {int_t / bound:.3f}")
    return int_b / bound, int_t / bound


def main():
    N, c = 40, 30
    results = []
    for r in (4, 8, 16, 32):
        # light variance below the cut: chi(below) ~ 1.8 X / r spread over depths 0..c-1; heavy at depth c
        nu = [1] * (N + 1)
        rho = [0.0] * (N + 1)
        nu_c = 120
        chi_c = nu_c * 0.25
        c1 = 1.6 / r
        chi_below = chi_c * c1 / (1 - c1)
        nu_low = 4
        per = chi_below / c / nu_low                      # per cell, nu_low cells per depth
        assert per <= 0.25
        rho_low = (1 - np.sqrt(1 - 4 * per)) / 2
        for d in range(c):
            nu[d] = nu_low; rho[d] = rho_low
        nu[c] = nu_c; rho[c] = 0.5
        rb, rt = run(N, c, 0.01, nu, rho, r, f"heavy top, r={r}")
        results.append((r, rb, rt))
        print()
    print("RESULT (reviewer): ratio > 1 means Theorem 1(b) as written (block counts) is violated:")
    for r, rb, rt in results:
        print(f"   r={r:3d}: block counts {rb:.3f}   top cuts {rt:.3f}")


if __name__ == "__main__":
    main()
