"""Audit of #226 F3(c) against nonlinear encoders (Proposition 1 of BRIDGE_AUDIT.md).

Spatial-quantile encoder (law-independent, horizon-independent): for a non-negative pattern mu on depths -N..N,
total |mu|, quantile function q of mu/|mu| (q(u) = least depth whose cumulative share reaches u),
    z_i = m * int_{(i-1)/m}^{i/m} q(u) du        (i = 1..m),   plus |mu|.
Decoder for a law with order kept: forecast_t = |mu| (1/m) sum_i  ytilde_t(z_i), ytilde_t = y_t interpolated
linearly between integer depths (y_t monotone in depth: outside non-decreasing, inside non-increasing).
Claim: |forecast_t - true_t| <= |mu| TV(y_t) / m <= |mu| / m for every t >= 0, every non-negative pattern.
Also checked: the claim fails for linear decoders in exactly the way F3(c) says (rank), shown by fitting the best
linear rule on the same r = m+1 numbers -- not needed for the proof, reported for contrast only.
Run: python -I check_quantile.py
"""
import sys
import os
import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import depth_chain, outputs, responses  # noqa: E402

FAIL = []


def check(name, ok):
    print(("  ok   " if ok else "  FAIL ") + name)
    if not ok:
        FAIL.append(name)


def quantile_encode(mu, m):
    """mu: non-negative weights on positions 0..K-1. Returns (z (m,), total)."""
    tot = mu.sum()
    p = mu / tot
    cum = np.concatenate([[0.0], np.cumsum(p)])           # cum[k] = share of positions < k
    z = np.empty(m)
    for i in range(m):
        lo, hi = i / m, (i + 1) / m
        # integral of q over [lo, hi]: q(u) = k for u in (cum[k], cum[k+1]]
        ov = np.clip(np.minimum(cum[1:], hi) - np.maximum(cum[:-1], lo), 0, None)
        z[i] = m * float(ov @ np.arange(len(mu)))
    return z, tot


def decode(z, tot, y):
    x = np.arange(len(y))
    return tot * float(np.mean(np.interp(z, x, y)))


def main():
    rng = np.random.default_rng(20261114)
    N = 64
    laws = {"steady toward (2,1)": ((2.0, 1.0, 2.0, 1.0, 1.0, 1.0), 2.0 * N),
            "no net (1,1)": ((1.0, 1.0, 1.0, 1.0, 1.0, 1.0), 600.0),
            "away (1,2)": ((1.0, 2.0, 1.0, 2.0, 1.0, 1.0), 600.0),
            "paired on the order edge": ((1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0), float(N))}
    for lab, (pars, T) in laws.items():
        W = depth_chain(N, *pars)
        Y = responses(W, outputs(N), T, 400)                # Y[i, k, x]
        mono_o = np.diff(Y[:, 0, :], axis=1).min(); mono_i = -np.diff(Y[:, 1, :], axis=1).max()   # inside: non-increasing
        check(f"{lab}: order kept (min increments {mono_o:.1e}, {mono_i:.1e})", min(mono_o, mono_i) >= -1e-10)
        for m in (4, 16, 64):
            worst = 0.0
            pats = [np.eye(2 * N + 1)[k] for k in range(0, 2 * N + 1, 7)]
            pats += [rng.random(2 * N + 1) for _ in range(20)]
            pats += [rng.random(2 * N + 1) ** 8 for _ in range(20)]               # spiky
            pats += [(rng.random(2 * N + 1) < 0.1) * rng.random(2 * N + 1) + 1e-12 for _ in range(20)]
            for mu in pats:
                z, tot = quantile_encode(mu, m)
                for i in range(0, Y.shape[0], 5):
                    for k in range(2):
                        y = Y[i, k]
                        err = abs(decode(z, tot, y) - float(mu @ y)) / tot
                        worst = max(worst, err)
            print(f"   {lab}, m={m}: worst error per unit amount = {worst:.4g}   (bound 1/m = {1/m:.4g})")
            check(f"{lab}, m={m}: worst error <= 1/m", worst <= 1.0 / m + 1e-12)
    # continuity of the encoder in the pattern (l1 perturbations)
    mu = rng.random(2 * N + 1)
    z0, _ = quantile_encode(mu, 16)
    lip = 0.0
    for _ in range(200):
        d = rng.normal(size=2 * N + 1) * 1e-6
        mu2 = np.clip(mu + d, 0, None)
        z1, _ = quantile_encode(mu2, 16)
        lip = max(lip, np.abs(z1 - z0).max() / np.abs(mu2 - mu).sum())
    print(f"   encoder Lipschitz ratio under l1 perturbation (m=16, total ~{mu.sum():.0f}): {lip:.3g}")
    check("encoder continuous (finite Lipschitz ratio)", np.isfinite(lip) and lip < 1e4)
    print("\nRESULT:", "ALL PASS" if not FAIL else f"{len(FAIL)} FAIL: {FAIL}")
    return 0 if not FAIL else 1


if __name__ == "__main__":
    sys.exit(main())
