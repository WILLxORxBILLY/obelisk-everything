"""Independent re-derivation of MT1-MT3 (starscream, tracker #234 intake). Sparse, oblique-projector route,
not the session's null_space route. Quantities: zero-frequency memory <c, N(-H)^-1 M p> / <c, Gbar p> and
mean memory time <c, N(-H)^-2 M p> / <c, N(-H)^-1 M p>, H = hidden generator on ker P."""
import sys, json
import numpy as np
import scipy.sparse as sp
import scipy.sparse.linalg as spl


def gen(n, links):
    r = np.array([l[2] for l in links]); a = np.array([l[0] for l in links]); b = np.array([l[1] for l in links])
    G = sp.coo_matrix((np.r_[r, r, -r, -r], (np.r_[b, a, a, b], np.r_[a, b, a, b])), shape=(n, n)).tocsc()
    return G


def cone(M, kh, kv, wall_slope_cells=1):
    cells = [(i, j) for i in range(-M, M + 1) for j in range(M + 1) if j >= abs(i)]
    idx = {c: k for k, c in enumerate(cells)}
    L = [(idx[i, j], idx[i + 1, j], kh) for (i, j) in cells if (i + 1, j) in idx]
    L += [(idx[i, j], idx[i, j + 1], kv) for (i, j) in cells if (i, j + 1) in idx]
    col = np.array([i + M for (i, j) in cells])
    return gen(len(cells), L), col, 2 * M + 1


def diluted(Lc, M, kh, kv, rng, frac=0.3, block=1):
    # block>1: missing-link pattern constant on blocks of `block` depth cells and `block` columns (fixed physical
    # correlation length when block scales with M)
    nb_c, nb_d = -(-Lc // block), -(-M // block)
    keepb = rng.uniform(size=(nb_c, nb_d)) > frac
    ix = lambda i, j: i * M + j
    L = [(ix(i, j), ix((i + 1) % Lc, j), kh) for i in range(Lc) for j in range(M) if keepb[i // block, j // block]]
    L += [(ix(i, j), ix(i, j + 1), kv) for i in range(Lc) for j in range(M - 1)]
    col = np.repeat(np.arange(Lc), M)
    return gen(Lc * M, L), col, Lc


def measures(G, col, ncol, cvis):
    n = G.shape[0]
    P = sp.csr_matrix((np.ones(n), (col, np.arange(n))), shape=(ncol, n))
    Nc = np.asarray(P.sum(1)).ravel()
    R = sp.csr_matrix((1.0 / Nc[col], (np.arange(n), col)), shape=(n, ncol))
    RP = (R @ P).tocsc()
    Q = (sp.identity(n, format='csc') - RP)
    H = (Q @ G @ Q).tocsc()
    A = (H - RP).tocsc()          # block diagonal on ker P (+) range R; on ker P it is H
    lu = spl.splu(A)
    p = cvis * Nc
    b = Q @ (G @ (R @ p))         # out-coupling M p, lies in ker P
    x1 = lu.solve(b); x2 = lu.solve(x1)
    # K-hat(0) = N (-H)^-1 M ; N = P G Q
    k0 = -cvis @ (P @ (G @ (Q @ x1)))
    k1 = cvis @ (P @ (G @ (Q @ x2)))
    g = cvis @ (P @ (G @ (R @ p)))
    return k0 / g, k1 / k0


if __name__ == "__main__":
    mode = sys.argv[1]
    out = {}
    if mode == "cone":
        kvr = float(sys.argv[2]); wave = sys.argv[3]
        for M in [int(x) for x in sys.argv[4].split(',')]:
            h = 1.0 / M
            G, col, nc = cone(M, 1 / h ** 2, kvr / h ** 2)
            u = np.arange(-M, M + 1) * h
            c = {"cos": np.cos(np.pi * u / 2), "sin": np.sin(np.pi * u), "cos3": np.cos(3 * np.pi * u / 2),
                 "gauss": np.exp(-((u - 0.5) / 0.15) ** 2)}[wave]
            out[M] = measures(G, col, nc, c)
            print(M, out[M], flush=True)
    else:
        kvr = float(sys.argv[2]); ndraw = int(sys.argv[3]); block_phys = float(sys.argv[5])
        for M in [int(x) for x in sys.argv[4].split(',')]:
            h = 1.0 / M
            block = max(1, int(round(block_phys * M))) if block_phys > 0 else 1
            vals = []
            for d in range(ndraw):
                rng = np.random.default_rng(777 + 31 * M + d)
                G, col, nc = diluted(M, M, 1 / h ** 2, kvr / h ** 2, rng, block=block)
                cc = np.cos(2 * np.pi * np.arange(M) / M)
                vals.append(measures(G, col, nc, cc))
            v = np.array(vals)
            out[M] = (v.mean(0).tolist(), v.std(0).tolist())
            print(M, block, out[M], flush=True)
