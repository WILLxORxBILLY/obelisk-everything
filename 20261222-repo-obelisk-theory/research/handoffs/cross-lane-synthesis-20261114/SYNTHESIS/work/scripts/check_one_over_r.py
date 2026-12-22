"""Check of the order-kernel bound (the '1/r law') on the chains of #226 part 3.

Claims checked (floating point; the proofs are in ../THEOREM.md):
  (B1) sigma_{r+1}(A) <= sqrt(tau(V) X) / r                       for every r >= 1
  (B2) sum_{k>r} sigma_k(A)^2 <= tau(V) X / r ... (via Eckart-Young, implied by B3)
  (B3) the explicit block-count predictor has  ||A - A_blocks||_HS^2 <= tau(V) X / r
where A: g -> (sum_x y_t(x) sqrt(chi_x) g_x) from l2 to L2([0,T]) x {outside, inside}, X = sum chi, tau(V) <= 2T.
Also: reproduces #226 table F counts (RMS normalisation, singular values above 0.1 / 0.01) as an identity check
of the operator, and reports the fluctuation-normalised residual  sum_{k>r} sigma_k^2 / (T X).

Run:  python -I check_one_over_r.py [quick]
"""
import sys
import os
import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import depth_chain, outputs, responses, operator_L2, increments_tau, greedy_blocks  # noqa: E402

QUICK = len(sys.argv) > 1 and sys.argv[1] == "quick"
FAIL = []


def check(name, ok):
    print(("  ok   " if ok else "  FAIL ") + name)
    if not ok:
        FAIL.append(name)


def block_predictor_error2(Y, T, chi, r):
    """||A - A_blocks||_HS^2 for the explicit predictor that replaces C_j by C_top(block of j)."""
    steps = Y.shape[0] - 1
    K = Y.shape[2]
    tau, _ = increments_tau(Y, T)
    chic = np.append(chi, 0.0)                      # cut index set -N..N+1
    X, tV = chic.sum(), tau.sum()
    lam = np.sqrt(X / tV)
    a = lam * tau + chic / lam
    blocks = greedy_blocks(a, r)
    assert len(blocks) <= r, (len(blocks), r)
    # Build the cumulative-count matrix C (cuts x states) and its block approximation.
    C = np.zeros((K + 1, K))
    for j in range(K + 1):
        C[j, j:] = np.sqrt(chi[j:]) if j < K else 0.0
    Cb = np.zeros_like(C)
    for (s, b) in blocks:
        Cb[s:b + 1] = C[b]
    # Weights: outside m_O(t) = sum_j w_{t,j} C_j ; inside m_I(t) = sum_j w'_{t,j} (tot - C_{j+1})
    from common import trap_weights
    wt = trap_weights(steps, T)
    yo, yi = Y[:, 0, :], Y[:, 1, :]
    wo = np.empty_like(yo); wo[:, 0] = yo[:, 0]; wo[:, 1:] = yo[:, 1:] - yo[:, :-1]
    wi = np.empty_like(yi); wi[:, -1] = yi[:, -1]; wi[:, :-1] = yi[:, :-1] - yi[:, 1:]
    Wo = np.zeros((steps + 1, K + 1)); Wo[:, :K] = wo
    Wi = np.zeros((steps + 1, K + 1)); Wi[:, 1:] = wi     # inside reads -C_{j+1} (plus the total, exact)
    Eo = Wo @ (C - Cb)
    Ei = -Wi @ (C - Cb)
    err2 = float(wt @ (Eo ** 2).sum(axis=1) + wt @ (Ei ** 2).sum(axis=1))
    # Sanity: the exact representation reproduces A (order kept => weights >= 0)
    tot = np.sqrt(chi)[None, :]
    Ao = Wo @ C
    Ai = Wi.sum(axis=1)[:, None] * tot - Wi @ C
    rep = max(np.abs(Ao - yo * np.sqrt(chi)[None, :]).max(), np.abs(Ai - yi * np.sqrt(chi)[None, :]).max())
    return err2, tV, X, rep, len(blocks)


def run_law(label, N, pars, T, steps, chi=None, rs=(1, 2, 4, 8, 16, 32)):
    W = depth_chain(N, *pars)
    c = outputs(N)
    Y = responses(W, c, T, steps)
    K = 2 * N + 1
    chi = np.ones(K) if chi is None else chi
    A = operator_L2(Y, T, chi)
    s = np.linalg.svd(A, compute_uv=False)
    tau, minw = increments_tau(Y, T)
    X, tV = chi.sum(), tau.sum()
    print(f"{label}: N={N}, T={T:g}, steps={steps}, min increment={minw:.2e}, tau(V)={tV:.4g} (<= 2T={2*T:g}), X={X:g}")
    check(f"{label} order kept (increments >= -1e-10)", minw >= -1e-10)
    check(f"{label} tau(V) <= 2T", tV <= 2 * T * (1 + 1e-9))
    rows = []
    for r in rs:
        if r + 1 > len(s):
            continue
        b1 = np.sqrt(tV * X) / r
        tail = float((s[r:] ** 2).sum())
        e2, _, _, rep, nb = block_predictor_error2(Y, T, chi, r)
        rows.append((r, s[r], b1, tail, e2, tV * X / r, nb))
        check(f"{label} r={r}: sigma_(r+1) <= sqrt(tau X)/r", s[r] <= b1 * (1 + 1e-9))
        check(f"{label} r={r}: Eckart-Young tail <= block error <= tau X / r", tail <= e2 * (1 + 1e-9) and e2 <= tV * X / r * (1 + 1e-9))
    check(f"{label} representation exact (|rep| < 1e-9)", rep < 1e-9)
    print("     r  sigma_(r+1)  sqrt(tauX)/r   EY tail     block err^2   tauX/r    rel.tail=tail/(T X)")
    for (r, sr, b1, tail, e2, b3, nb) in rows:
        print(f"   {r:4d}  {sr:10.4g}  {b1:10.4g}  {tail:10.4g}  {e2:10.4g}  {b3:10.4g}   {tail/(T*X):.4g}")
    return s, Y


def main():
    print("== Identity check against #226 table F (RMS normalisation: sigma / sqrt(T)) ==")
    # steady transport toward the surface row, toward 2, away 1, surface 1/1, horizon two crossing times 2N/(a-b)=2N
    Ns = (16, 32, 64) if QUICK else (16, 32, 64, 128, 256)
    counts = []
    for N in Ns:
        T = 2.0 * N
        R = 3.0
        steps = int(4 * R * T)
        W = depth_chain(N, 2.0, 1.0, 2.0, 1.0, 1.0, 1.0)
        Y = responses(W, outputs(N), T, steps)
        s = np.linalg.svd(operator_L2(Y, T), compute_uv=False) / np.sqrt(T)
        counts.append((N, int((s > 0.1).sum()), int((s > 0.01).sum())))
    print("   N, #sigma>0.1, #sigma>0.01:", counts)
    ref = {16: (5, 11), 32: (7, 14), 64: (9, 18), 128: (12, 23), 256: (16, 30)}
    check("#226 table F counts reproduced", all(ref[N] == (a, b) for (N, a, b) in counts))

    print("\n== The bounds on laws of #226 (Euclidean chi = 1 on depths) ==")
    big = 64 if QUICK else 256
    laws = [
        ("steady toward (2,1)", (2.0, 1.0, 2.0, 1.0, 1.0, 1.0), lambda N: 2.0 * N),
        ("no net transport (1,1)", (1.0, 1.0, 1.0, 1.0, 1.0, 1.0), lambda N: float(N * N) if N <= 64 else 4096.0),
        ("transport away (1,2)", (1.0, 2.0, 1.0, 2.0, 1.0, 1.0), lambda N: float(N * N) if N <= 64 else 4096.0),
        ("fixed horizon 4 (2,1)", (2.0, 1.0, 2.0, 1.0, 1.0, 1.0), lambda N: 4.0),
    ]
    for (lab, pars, Tf) in laws:
        for N in (16, big):
            T = Tf(N)
            steps = int(min(4 * 3.0 * T, 20000))
            run_law(lab, N, pars, T, steps)

    print("\n== Depth-varying random rates (order is kept for any birth-death chain) ==")
    rng = np.random.default_rng(2026_11_14)
    for trial in range(3):
        N = 40
        ro = rng.uniform(0.2, 3.0, N + 1)
        ra = rng.uniform(0.2, 3.0, N + 1)
        pars = (lambda m, ro=ro: ro[m], lambda m, ra=ra: ra[m], lambda m, ro=ro: ro[-m], lambda m, ra=ra: ra[-m],
                rng.uniform(0.1, 2), rng.uniform(0.1, 2))
        chi = rng.uniform(0.0, 0.25, 2 * N + 1)   # an arbitrary variance profile (Bernoulli: rho(1-rho) <= 1/4)
        run_law(f"random law {trial}", N, pars, 60.0, 3000, chi=chi, rs=(1, 3, 9, 27))

    print("\n== Fluctuation-normalised residual: bounded uniformly in N (steady toward, 2 crossing times) ==")
    for N in Ns:
        T = 2.0 * N
        W = depth_chain(N, 2.0, 1.0, 2.0, 1.0, 1.0, 1.0)
        Y = responses(W, outputs(N), T, int(12 * T))
        s = np.linalg.svd(operator_L2(Y, T), compute_uv=False)
        X = 2 * N + 1
        rel = [float((s[r:] ** 2).sum() / (T * X)) for r in (1, 2, 4, 8, 16)]
        print(f"   N={N:4d}  rel residual after r=1,2,4,8,16: " + "  ".join(f"{v:.3e}" for v in rel)
              + "   bound 2/r: " + "  ".join(f"{2/r:.3f}" for r in (1, 2, 4, 8, 16)))
        check(f"N={N}: rel residual <= 2/r for r in 1..16", all(v <= 2 / r for v, r in zip(rel, (1, 2, 4, 8, 16))))

    print("\nRESULT:", "ALL PASS" if not FAIL else f"{len(FAIL)} FAIL: {FAIL}")
    return 0 if not FAIL else 1


if __name__ == "__main__":
    sys.exit(main())
