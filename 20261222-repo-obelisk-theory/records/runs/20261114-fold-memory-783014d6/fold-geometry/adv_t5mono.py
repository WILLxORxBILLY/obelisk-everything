"""Adversary: Theorem 5's 'W_T grows with T, so k(eps, T) never falls as T grows'.
(1) the abstract counterexample; (2) a fold lattice (cone, column-dependent vertical rates) where it falls;
(3) the report's own uniform cones at every eps of T5 (T5b checked only eps = 1e-4)."""
import numpy as np

_src = open("/private/tmp/claude-501/-Users-will-Developer-obelisk/783014d6-035d-4b31-a5ed-c10adf3bc009/"
            "scratchpad/fold-geometry/geometry_checks.py").read()
ns = {}
exec(_src[:_src.index('print("== T1.')], ns)                       # build, fold_of, cone, parts, ... (no checks run)
exec(_src[_src.index("def info_rank"):_src.index("eps_list = [1e-2")], ns)
cone, info_rank, uniform_lift = ns["cone"], ns["info_rank"], ns["uniform_lift"]


def counts(lam, C, eps, Ts):
    out = []
    for T in Ts:
        S = lam[:, None] + lam[None, :]
        F = 1 / S if np.isinf(T) else (1 - np.exp(-S * T)) / S
        sv = np.sqrt(np.clip(np.linalg.eigvalsh(C * F)[::-1], 0, None))
        out.append(int((sv > eps * sv[0]).sum()))
    return out


Ts = [1e-8, 1e-6, 1e-4, 1e-2, 1, np.inf]
print("(1) H = diag(-1, -1e6), N = I, eps = 1e-2: counts by horizon", Ts, "->",
      counts(np.array([1.0, 1e6]), np.eye(2), 1e-2, Ts))

# (2) a cone lattice, M = 2, vertical rate 1 in column +1 and 1e6 everywhere else
M = 2
G, P, cells, idx = cone(M, 1.0, kv_fn=lambda i, j: 1.0 if i == 1 else 1e6)
for eps in (1e-1, 1e-2):
    out, r, lo, hi = info_rank(G, P, uniform_lift(P), [eps], Ts)
    print(f"(2) cone M=2, kv=1 in column +1, 1e6 elsewhere, eps={eps:.0e}: rank {r}, counts by horizon",
          [out[T, eps] for T in Ts])

# (3) the report's uniform cones (kh = 1/h^2, kv = 10/h^2), all three eps, finer horizon grid
Ts3 = [1e-5, 3e-5, 1e-4, 3e-4, 1e-3, 3e-3, 1e-2, 3e-2, 1e-1, 1.0, np.inf]
for M in (4, 8, 12):
    h = 1.0 / M
    G, P, cells, idx = cone(M, 1.0 / h ** 2, 10.0 / h ** 2)
    out, r, lo, hi = info_rank(G, P, uniform_lift(P), [1e-2, 1e-4, 1e-6], Ts3)
    for eps in (1e-2, 1e-4, 1e-6):
        seq = [out[T, eps] for T in Ts3]
        mono = all(seq[i] <= seq[i + 1] for i in range(len(seq) - 1))
        print(f"(3) M={M} eps={eps:.0e}: {seq} {'monotone' if mono else 'FALLS'}")
