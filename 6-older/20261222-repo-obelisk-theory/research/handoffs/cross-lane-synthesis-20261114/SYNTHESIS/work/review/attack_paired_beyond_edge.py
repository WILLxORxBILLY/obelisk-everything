"""Reviewer's constructive attack (b): #226 laws with paired moves (two depths toward the surface row) beyond the
order edge (#226 F3 (d): order holds while the two-depth rate does not exceed the one-depth rate toward the surface).

For each law: is y_t monotone in depth?  Then, with chi = 1 on every signed depth (product, Gaussian/linear decoder),
the error of the greedy block counts of (1.1), sup_t E Var(m_t | M) against max chi(B-) and X / r; and, for
contrast, the time-averaged Eckart-Young lower bound for ANY r linear statistics (a lower bound on sup_t as well).
Outside channel only (O = signed depth > 0), depths -N..N, scripts/common.py conventions.
Run: python -I attack_paired_beyond_edge.py
"""
import os
import sys
import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "scripts"))
from common import depth_chain, outputs, responses, greedy_blocks  # noqa: E402


def block_err(y, blocks):
    return sum(float(((y[a:b + 1] - y[a:b + 1].mean()) ** 2).sum()) for (a, b) in blocks)


def run(label, N, one, two, away, T, rs=(2, 4, 8, 16)):
    W = depth_chain(N, one, away, one, away, 1.0, 1.0, two_o=two, two_i=two)
    Y = responses(W, outputs(N), T, 400)[:, 0, :]               # Y[i, x] outside response, x = -N..N
    mono = float(np.min(np.diff(Y, axis=1)))
    from scipy.linalg import expm
    for t in np.linspace(1e-3, 1.0, 100):                        # early times: where paired moves first break order
        mono = min(mono, float(np.min(np.diff(outputs(N)[0] @ expm(W * t)))))
    K = 2 * N + 1
    chi = np.ones(K)
    X = float(K)
    s = np.linalg.svd(Y, compute_uv=False)
    print(f"{label}: one={one}, two={two}, away={away}, N={N}, T={T:g}: min increment in depth {mono:+.3e}"
          + ("  (order kept)" if mono >= -1e-10 else "  (ORDER LOST)"))
    for r in rs:
        blocks = greedy_blocks(chi.copy(), r)
        jb = max(chi[a:b].sum() for (a, b) in blocks)
        sup = max(block_err(Y[i], blocks) for i in range(Y.shape[0]))
        ey = float((s[r:] ** 2).sum()) / Y.shape[0]
        print(f"   r={r:3d}: sup_t err(block counts) = {sup:8.4f}   max chi(B-) = {jb:6.2f}   X/r = {X / r:7.3f}"
              f"   ratio to X/r = {sup / (X / r):6.3f}   | any r linear stats, time-avg lower bound = {ey:.4g}")


def main():
    N = 32
    for two in (1.0, 1.05, 1.5, 3.0, 10.0):
        run("paired", N, 1.0, two, 1.0, T=4.0 * N / (1.0 + 2 * two - 1.0) + 8.0)
    print()
    run("parity-dominated (one-depth moves rare)", N, 0.01, 1.0, 0.01, T=200.0, rs=(2, 4, 8, 16, 32))
    print()
    run("parity-dominated, one-depth moves very rare", 64, 1e-4, 1.0, 1e-4, T=100.0, rs=(4, 8, 16, 32, 64))


if __name__ == "__main__":
    main()
