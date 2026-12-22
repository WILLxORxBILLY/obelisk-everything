"""p10 work.py: work available from an arriving distribution, and how smearing lowers it.

Agent-written, 2026-11-11. Run:
  cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python work.py > work.out

Conventions (same as p04's two-cast walk, walk_core.dist_dp): a place at cast length d emits 1 unit,
share pD heads down, 1-pD across; first step taken in the emitted heading, then d-1 times: switch
with chance a, move one cell.  Strip index k = number of down steps (0 = across cast point,
d = down cast point).  Removal keeps exp(-gamma) per step.

Work measures (defined in RESULT.md):
  entropic:   W = theta * E * D(p || u_N)     (u_N uniform on a FIXED window of N surface cells)
              = theta * E * (ln N - H(p)),     so on a fixed window only the entropy H matters.
  threshold:  W_b = sum_k (A_k - b)_+          (A_k amount arriving at cell k, b per-cell barrier)
"""
import numpy as np
from math import exp, log, sqrt, pi, e as E_

rng = np.random.default_rng(20261111)


def joint(d, a, pD=0.5, gamma=0.0):
    """arrival amounts resolved by (cell k, heading at arrival): returns (Dk, Xk), arrays of len d+1"""
    q = exp(-gamma)
    D = np.zeros(d + 1); X = np.zeros(d + 1)
    D[1] = pD * q; X[0] = (1 - pD) * q
    for _ in range(d - 1):
        nD = (1 - a) * D + a * X
        nX = (1 - a) * X + a * D
        D = np.zeros(d + 1); X = np.zeros(d + 1)
        D[1:] = nD[:-1] * q
        X[:] = nX * q
    return D, X


def H(p):
    p = np.asarray(p, float).ravel()
    p = p[p > 0]
    s = p.sum()
    p = p / s
    return float(-(p * np.log(p)).sum())


def var_formula(d, a):
    rho = 1 - 2 * a
    return 0.25 * (d * (1 + rho) / (1 - rho) - 2 * rho * (1 - rho ** d) / (1 - rho) ** 2)


print("== 1. General theorem check: doubly stochastic smoothing never raises either work measure ==")
N = 12
worst_D = -1e9; worst_b = -1e9
for trial in range(4000):
    A = rng.exponential(size=N) ** 3
    A /= A.sum()
    # random doubly stochastic matrix as a mixture of permutation matrices (Birkhoff)
    m = rng.integers(1, 6)
    w = rng.dirichlet(np.ones(m))
    S = np.zeros((N, N))
    for wi in w:
        S[np.arange(N), rng.permutation(N)] += wi
    B = S @ A
    dD = (log(N) - H(B)) - (log(N) - H(A))
    b = rng.uniform(0, 0.3)
    dW = np.clip(B - b, 0, None).sum() - np.clip(A - b, 0, None).sum()
    worst_D = max(worst_D, dD); worst_b = max(worst_b, dW)
print(f"max increase of D(p||u) over 4000 random smoothings: {worst_D:.3e} (theorem: <= 0)")
print(f"max increase of threshold work over 4000 random smoothings: {worst_b:.3e} (theorem: <= 0)")
print()

print("== 2. Monotonicity in cast length d of the entropy of the arrival (fixed window) ==")
dmax = 400
agrid = [0.01, 0.02, 0.05, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 0.95, 1.0]
for a in agrid:
    Hj = []; Hc = []
    for d in range(1, dmax + 1):
        Dk, Xk = joint(d, a)
        Hj.append(H(np.concatenate([Dk, Xk])))
        Hc.append(H(Dk + Xk))
    Hj = np.array(Hj); Hc = np.array(Hc)
    dj = np.diff(Hj).min(); dc = np.diff(Hc).min()
    gap = Hj - Hc
    print(f"a={a:5.2f}: min step of H_joint={dj:+.2e}  min step of H_cell={dc:+.2e}  "
          f"H_joint-H_cell in [{gap.min():.4f},{gap.max():.4f}] (ln2={log(2):.4f})"
          f"  H_cell(d=400)={Hc[-1]:.4f}")
print()

print("== 3. Entropic work per unit emitted, W/(theta e) = exp(-gamma d) (ln N - H_cell), N = 513 ==")
N = 513
lnN = log(N)
print("columns: d | smearing a=0.1: H_cell, work fraction omega=1-H/lnN, W | removal gamma=0.05 (a=0): W | both: W"
      " | local-CLT H ~ 0.5 ln(2 pi e Var K)")
for d in [1, 2, 4, 8, 16, 32, 64, 128, 256, 512]:
    Dk, Xk = joint(d, 0.1)
    hc = H(Dk + Xk)
    w_s = lnN - hc
    w_r = exp(-0.05 * d) * (lnN - log(2)) if d > 0 else 0
    w_b = exp(-0.05 * d) * w_s
    hclt = 0.5 * log(2 * pi * E_ * var_formula(d, 0.1))
    print(f"d={d:4d} | H={hc:7.4f} omega={1-hc/lnN:6.4f} W={w_s:7.4f} | W_rem={w_r:9.5f} | W_both={w_b:9.5f} | H_CLT={hclt:7.4f}")
print()

print("== 4. At fixed d, entropy against switching chance a: smearing is greatest at a*(d), not at large a ==")
ag = np.linspace(0.0005, 0.9995, 2000)
for d in [8, 16, 32, 64, 128, 256]:
    hs = np.array([H(sum(joint(d, a))) for a in ag])
    i = int(np.argmax(hs))
    # own-strip reference: D_own = ln(d+1) - H
    print(f"d={d:4d}: a*={ag[i]:.4f}  a*d={ag[i]*d:6.3f}  H_max={hs[i]:.4f}  ln(d+1)={log(d+1):.4f}  "
          f"H(a=0)={log(2):.4f}  H(a=0.5)={H(sum(joint(d, 0.5))):.4f}  H(a->1)={hs[-1]:.4f}")
print()
print("   own-strip reference D_own(d) = ln(d+1) - H_cell(d), a = 0.1 (NOT monotone):")
row = []
for d in [1, 2, 4, 8, 16, 24, 32, 48, 64, 128, 256, 512]:
    row.append(f"d={d}:{log(d+1)-H(sum(joint(d, 0.1))):.4f}")
print("   " + "  ".join(row))
print()

print("== 5. Threshold work: peak arrival per cell and the emission needed to exceed a per-cell barrier b ==")
print("monotonicity of max_k P_{a,d}(k) in d (d = 1..400):")
for a in agrid:
    mx = np.array([np.max(sum(joint(d, a))) for d in range(1, dmax + 1)])
    inc = np.diff(mx)
    print(f"  a={a:5.2f}: largest rise of the peak from d to d+1 = {inc.max():+.3e}  peak(d=400)={mx[-1]:.5f}")
print("emission needed for some cell to reach b, e*/b = 1/(exp(-gamma d) max_k P(k)):")
print("  d | smearing a=0.1 | removal gamma=0.05 | both | sqrt(2 pi Var K) (local CLT, smearing)")
for d in [1, 2, 4, 8, 16, 32, 64, 128, 256]:
    ps = np.max(sum(joint(d, 0.1)))
    pr = 0.5 if d >= 1 else 1.0
    print(f"  d={d:4d} | {1/ps:9.3f} | {exp(0.05*d)/pr:11.3f} | {exp(0.05*d)/ps:12.3f} | {sqrt(2*pi*var_formula(d, 0.1)):8.3f}")
print()

print("== 6. 'However hard they emit': share of the arrival above a per-cell barrier b, far place (d=64) vs near (d=2), a=0.1 ==")
print("  e/b | far: work share W_b/E, stirring share | near: work share")
for eb in [1, 2, 5, 10, 20, 50, 100, 1000]:
    Pf = sum(joint(64, 0.1)); Pn = sum(joint(2, 0.1))
    wf = np.clip(eb * Pf - 1, 0, None).sum() / eb
    wn = np.clip(eb * Pn - 1, 0, None).sum() / eb
    print(f"  {eb:6.0f} | {wf:7.4f}  {1-wf:7.4f} | {wn:7.4f}")
print()

print("== 7. Joint (cell, heading) entropy step at a=1 and a=0 (equality cases of the theorem) ==")
for a in [0.0, 1.0]:
    print(f"  a={a}: H_joint for d=1..8:", [round(H(np.concatenate(joint(d, a))), 6) for d in range(1, 9)])
