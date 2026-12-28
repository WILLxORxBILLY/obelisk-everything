"""After the adversarial check: exact (all-order) zero-frequency memory and its mean duration, under refinement,
for the fixed-depth cone and for a flat cylinder with randomly missing links. Agent-written, 2026-11-14,
session 783014d6; scratch only. Diffusive scaling: h = 1/M, rates kappa/h^2, kh = 1, kv = 10.
Mean memory time tau = <v, N (-H)^-2 M v> / <v, N (-H)^-1 M v> (first moment of the kernel over its integral)."""
import numpy as np
from scipy.linalg import null_space

ok_all = True


def report(name, ok, detail=""):
    global ok_all
    ok_all &= bool(ok)
    print(("PASS " if ok else "FAIL ") + name + (" | " + detail if detail else ""), flush=True)


def build(n, links):
    G = np.zeros((n, n))
    for a, b, r in links:
        G[b, a] += r; G[a, a] -= r; G[a, b] += r; G[b, b] -= r
    return G


def measures(G, P, R, p):
    K0 = null_space(P)
    TG = K0.T @ G @ K0
    Nq = P @ G @ K0
    Mq = K0.T @ G @ R
    x1 = np.linalg.solve(-TG, Mq @ p)
    x2 = np.linalg.solve(-TG, x1)
    w = p / P.sum(1)                       # concentration profile = p / (column weight): the weighted pairing
    k0 = w @ (Nq @ x1)                     # <p, K p> in the inner product sum p q / column weight
    k1 = w @ (Nq @ x2)
    g = w @ (P @ G @ R @ p)
    return k0 / g, k1 / k0


def cone(M, kh, kv):
    cells = [(i, j) for i in range(-M, M + 1) for j in range(M + 1) if j >= abs(i)]
    idx = {c: k for k, c in enumerate(cells)}
    links = [(idx[i, j], idx[i + 1, j], kh) for (i, j) in cells if (i + 1, j) in idx]
    links += [(idx[i, j], idx[i, j + 1], kv) for (i, j) in cells if (i, j + 1) in idx]
    G = build(len(cells), links)
    P = np.zeros((2 * M + 1, len(cells)))
    for (i, j), k in idx.items():
        P[i + M, k] = 1
    return G, P


def diluted(Lc, M, kh, kv, seed):
    rr = np.random.default_rng(seed)
    keep = rr.uniform(size=(Lc, M)) > 0.3
    ix = lambda i, j: i * M + j
    links = [(ix(i, j), ix((i + 1) % Lc, j), kh) for i in range(Lc) for j in range(M) if keep[i, j]]
    links += [(ix(i, j), ix(i, j + 1), kv) for i in range(Lc) for j in range(M - 1)]
    G = build(Lc * M, links)
    P = np.zeros((Lc, Lc * M))
    for i in range(Lc):
        P[i, i * M:(i + 1) * M] = 1
    return G, P


res_c, res_d = {}, {}
for M in (8, 16, 24, 32, 40):
    h = 1.0 / M
    G, P = cone(M, 1 / h ** 2, 10 / h ** 2)
    R = P.T / P.sum(1)[None, :]
    u = np.arange(-M, M + 1) * h
    c = np.cos(np.pi * u / 2)                       # one smooth wave across the disc's diameter
    res_c[M] = measures(G, P, R, c * P.sum(1))
    vals = []
    for d in range(3):
        Gd, Pd = diluted(M, M, 1 / h ** 2, 10 / h ** 2, 1000 * M + d)
        Rd = Pd.T / Pd.sum(1)[None, :]
        cc = np.cos(2 * np.pi * np.arange(M) / M)
        vals.append(measures(Gd, Pd, Rd, cc * Pd.sum(1)))
    res_d[M] = np.mean(vals, axis=0)
for M in res_c:
    print(f"     M={M:2d}: cone memory/drift {res_c[M][0]:+.4f}, mean memory time {res_c[M][1]:.2e} | "
          f"random links memory/drift {res_d[M][0]:+.4f}, mean memory time {res_d[M][1]:.2e}")
Ms = np.array(list(res_c))
sc = np.polyfit(np.log(Ms), np.log([res_c[M][1] for M in Ms]), 1)[0]
sd = np.polyfit(np.log(Ms), np.log([res_d[M][1] for M in Ms]), 1)[0]
report("MT1 both memories have a finite exact size under refinement (no growth like the first-order estimate)",
       all(abs(res_c[M][0]) < 0.2 and abs(res_d[M][0]) < 0.2 for M in Ms), "")
tc = [res_c[M][1] for M in Ms]
steps = np.abs(np.diff(tc))
report("MT2 the cone's memory keeps a finite duration under refinement: successive changes shrink and the last "
       "is under 5%", all(steps[i + 1] < steps[i] for i in range(len(steps) - 1)) and steps[-1] < 0.05 * tc[-1],
       "mean memory times " + ", ".join(f"{t:.3e}" for t in tc))
report("MT3 the random-link memory's duration shrinks under refinement, toward an instantaneous renormalisation",
       sd < -1.0, f"slope of mean memory time against M: {sd:+.2f}")
print("ALL PASS" if ok_all else "SOMETHING FAILED")
