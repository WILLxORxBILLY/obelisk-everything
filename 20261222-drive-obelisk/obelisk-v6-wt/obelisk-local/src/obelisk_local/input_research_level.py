"""Level-space arithmetic from l-gct-086/search, b52ee004."""

from math import comb

import numpy as np

from .input_research_common import integer, obj, require, vector
from .snapshot import schema


def sig_batch(t):
    """t: (S,p,q) complex. returns (S, min(p,q)+1): sigma_k."""
    S, p, q = t.shape
    f = np.zeros((S, 1 << q), dtype=complex)
    f[:, 0] = 1
    masks_with = [[m for m in range(1 << q) if m >> j & 1] for j in range(q)]
    for i in range(p):
        g = f.copy()
        for j in range(q):
            mw = np.array(masks_with[j])
            g[:, mw] += t[:, i, j][:, None] * f[:, mw ^ (1 << j)]
        f = g
    K = min(p, q)
    pc = np.array([(m).bit_count() for m in range(1 << q)])
    out = np.zeros((S, K + 1), dtype=complex)
    for k in range(K + 1):
        out[:, k] = f[:, pc == k].sum(axis=1)
    return out


def grad_batch(t):
    """returns G: (S, K+1, p, q): d sigma_k / d t_ij = sigma_{k-1}(minor ij)."""
    S, p, q = t.shape
    K = min(p, q)
    G = np.zeros((S, K + 1, p, q), dtype=complex)
    for i in range(p):
        ri = [a for a in range(p) if a != i]
        for j in range(q):
            cj = [b for b in range(q) if b != j]
            s = sig_batch(t[:, ri][:, :, cj]) if (p > 1 and q > 1) else np.ones((S, 1), dtype=complex)
            G[:, 1 : 1 + s.shape[1], i, j] = s[:, :K]
    return G


def rho(B, p=4, q=4, S=512):
    """Scale-free residual: RMS of (sum_k |sigma_k|^2)^(1/2), k=2..4, over S random members t of span(B) with ||t||_F = 1."""
    Q, _ = np.linalg.qr(B.T)
    rng = np.random.default_rng(12345)
    u = rng.normal(size=(S, B.shape[0])) + 1j * rng.normal(size=(S, B.shape[0]))
    u /= np.linalg.norm(u, axis=1, keepdims=True)
    s = sig_batch((u @ Q.T).reshape(S, p, q))[:, 2:]
    return float(np.sqrt(np.mean(np.sum(np.abs(s) ** 2, axis=1))))


def smin(B):
    if np.min(np.linalg.norm(B, axis=1)) < 1e-14:
        return 0.0
    Bn = B / np.linalg.norm(B, axis=1, keepdims=True)
    return float(np.linalg.svd(Bn, compute_uv=False)[-1])


def run(parts, rng, Xs=None, iters=20, p=4, q=4):
    d = sum(b.shape[0] for b, D in parts)
    S = int(1.6 * comb(d + 3, 4)) + 10
    U = rng.normal(size=(S, d)) + 1j * rng.normal(size=(S, d))
    if Xs is None:
        Xs = [
            (rng.normal(size=(b.shape[0], D.shape[0])) + 1j * rng.normal(size=(b.shape[0], D.shape[0]))) * 0.7
            for b, D in parts
        ]

    def basis(Xs):
        return np.vstack([b + x @ D for (b, D), x in zip(parts, Xs)])

    def mx(Xs):
        return max(float(np.abs(x).max()) for x in Xs)

    def resid(Xs):
        t = (U @ basis(Xs)).reshape(S, p, q)
        return sig_batch(t)[:, 2:], t

    B0 = basis(Xs)
    mx0 = mx(Xs)
    mxpath = mx0
    lam = 1e-2
    r, t = resid(Xs)
    cost = np.vdot(r, r).real
    c0 = cost
    reason = "iters"
    it = 0
    for it in range(iters):
        G = grad_batch(t)[:, 2:].reshape(S, min(p, q) - 1, p * q)
        Js = []
        off = 0
        for (b, D), x in zip(parts, Xs):
            di = b.shape[0]
            Gf = G @ D.T
            Js.append(
                (Gf[:, :, None, :] * U[:, None, off : off + di, None]).reshape(
                    S * (min(p, q) - 1), di * D.shape[0]
                )
            )
            off += di
        J = np.hstack(Js)
        rv = r.reshape(-1)
        JH = J.conj().T
        A_ = JH @ J
        g = JH @ rv
        while lam <= 1e13:
            try:
                dx = np.linalg.solve(A_ + lam * np.diag(np.diag(A_).real + 1e-12), -g)
            except np.linalg.LinAlgError:
                lam *= 10
                continue
            Xn = []
            o = 0
            for x in Xs:
                Xn.append(x + dx[o : o + x.size].reshape(x.shape))
                o += x.size
            rn, tn = resid(Xn)
            cn = np.vdot(rn, rn).real
            if cn < cost:
                Xs, r, t, cost = Xn, rn, tn, cn
                lam = max(lam / 3, 1e-13)
                mxpath = max(mxpath, mx(Xs))
                break
            lam *= 4
            if lam > 1e13:
                break
        if cost < 1e-22:
            reason = "tol"
            break
        if lam > 1e13:
            reason = "stalled"
            break
    B = basis(Xs)
    return (
        {
            "c0": float(c0),
            "c": float(cost),
            "ratio": float(cost / c0) if c0 else None,
            "rho0": rho(B0, p, q),
            "rho": rho(B, p, q),
            "mx0": mx0,
            "mxpath": mxpath,
            "mxend": mx(Xs),
            "iters": it + 1,
            "reason": reason,
            "smin": smin(B),
        },
        B0,
        B,
    )


ROWC = np.array(
    [np.outer(np.eye(4)[i], np.eye(4)[j] - np.eye(4)[3]).reshape(-1) for i in range(4) for j in range(3)],
    dtype=complex,
)  # row sums 0: 12
COLC = np.array(
    [np.outer(np.eye(4)[i] - np.eye(4)[3], np.eye(4)[j]).reshape(-1) for i in range(3) for j in range(4)],
    dtype=complex,
)  # col sums 0: 12


def rank(A, tol=1e-8):
    s = np.linalg.svd(A, compute_uv=False)
    return int((s > tol * s[0]).sum())


def inter(B, C):
    return B.shape[0] + C.shape[0] - rank(np.vstack([B, C]))


def null(A, tol=1e-8):
    _u, s, vh = np.linalg.svd(A)
    k = int((s > tol * s[0]).sum())
    return vh[k:].conj()  # rows: null vectors (A v = 0)


def analyse(B, rng, S=80):
    p = q = 4
    d = B.shape[0]
    Q, _ = np.linalg.qr(B.T)
    B = Q.T  # orthonormal basis rows (Hermitian)
    U = rng.normal(size=(S, d)) + 1j * rng.normal(size=(S, d))
    t = (U @ B).reshape(S, p, q)
    G = grad_batch(t)[:, 2:].reshape(S * 3, 16)  # d sigma_k / dt, k = 2,3,4 (bilinear pairing)
    # first-order extension: v in sum-zero with <G, v> = 0
    A = np.vstack([G, np.ones((1, 16))])
    nv = null(A)  # contains L
    e1 = nv.shape[0] - d
    # tangent dimension of the variety of d-dim level spaces at L: psi in Hom(L, Z/L)
    Comp = null(np.vstack([B.conj(), np.ones((1, 16))]))  # complement of L inside sum-zero (Hermitian-orth)
    Comp = Comp[: 15 - d]
    Gr = grad_batch(t)[:, 2:]  # (S,3,4,4)
    Gf = Gr.reshape(S, min(p, q) - 1, p * q) @ Comp.T  # (S,3,15-d)
    Jt = (Gf[:, :, None, :] * U[:, None, :, None]).reshape(S * 3, d * (15 - d))
    tang = d * (15 - d) - rank(Jt)
    return {"r": inter(B, DCB), "rowc": inter(B, ROWC), "colc": inter(B, COLC), "e1": e1, "tang": tang}


def E(i, j):
    m = np.zeros((4, 4))
    m[i, j] = 1
    return m.reshape(-1)


# doubly centred basis (9) and totals basis (6), real
DCB = np.array([E(i, j) - E(i, 3) - E(3, j) + E(3, 3) for i in range(3) for j in range(3)], dtype=complex)
MB = np.array(
    [np.outer(np.eye(4)[i] - np.eye(4)[3], np.ones(4)).reshape(-1) for i in range(3)]
    + [np.outer(np.ones(4), np.eye(4)[j] - np.eye(4)[3]).reshape(-1) for j in range(3)],
    dtype=complex,
)


def exact(data):
    # Sparse polynomial DP indexed by column mask and exponent vector.
    basis = data["basis"]
    p, q = len(basis[0]), len(basis[0][0])
    require(
        all(len(M) == p and all(len(row) == q for row in M) for M in basis), "Use a common rectangular shape."
    )
    d = len(basis)
    f = {(0, (0,) * d): 1}
    for i in range(p):
        nxt = dict(f)
        for (mask, powers), c in f.items():
            for j in range(q):
                if mask >> j & 1:
                    continue
                for a, m in enumerate(basis):
                    if m[i][j]:
                        key = (mask | 1 << j, powers[:a] + (powers[a] + 1,) + powers[a + 1 :])
                        nxt[key] = nxt.get(key, 0) + c * m[i][j]
        f = nxt
    coefficients = {}
    for (mask, powers), c in f.items():
        if mask:
            coefficients[powers] = coefficients.get(powers, 0) + c
    terms = [{"powers": list(m), "coefficient": str(c)} for m, c in coefficients.items() if c]
    return {"all_subpermanent_sums_vanish": not terms, "nonzero_terms": len(terms), "first_terms": terms[:16]}


def bethe(data):
    a, b = 1, 1
    values = []
    for [[u, v], [w, x]] in data["blocks"]:
        det = u * x - v * w
        greater = max(u * x, v * w)
        require(greater, "A positive matching is required in every block.")
        values.append({"determinant": det, "equal": det == 0, "ratio": (u * x + v * w) / greater})
        a *= u * x + v * w
        b *= greater
    return {"permanent": str(a), "bethe": str(b), "ratio": a / b, "per_block": values}


def _array(arr, p, q):
    require(all(len(m) == p * q for m in arr), "Each matrix must be flattened in row-major order.")
    M = np.array([[complex(*x) if isinstance(x, list) else x for x in row] for row in arr], dtype=complex)
    require(np.max(np.abs(M.sum(axis=1))) < 1e-8, "Basis and directions must have total sum zero.")
    require(np.linalg.matrix_rank(M, tol=1e-9) == len(M), "Use independent matrices.")
    return M


def rechart(B, parts, gauge):
    """Express a supplied point in the requested chart, preserving its span."""
    if gauge:
        require(len(parts) == 2, "Gauge-free coordinates require two blocks.")
        (k, D), (m, V) = parts
        r, d = len(k), len(k) + len(m)
        require(
            len(V) >= len(D) and np.allclose(V[-len(D) :], D, atol=1e-10, rtol=0),
            "For gauge-free charts the second block must repeat the first directions at its end.",
        )
        frame = np.vstack((k, m, V))
        require(np.linalg.matrix_rank(frame, tol=1e-9) == len(frame), "Singular gauge frame.")
        C = B @ np.linalg.pinv(frame)
        require(np.max(np.abs(C @ frame - B)) < 1e-8, "Point outside the gauge frame.")
        X = np.linalg.solve(C[:, :d], C[:, d:])
        require(np.max(np.abs(X[:r, : -len(D)]), initial=0) < 1e-8, "Point violates gauge constraint.")
        return [X[:r, -len(D) :], X[r:]]
    xs = []
    off = 0
    for base, dirs in parts:
        k = len(base)
        frame = np.vstack((base, dirs))
        sub = B[off : off + k]
        C = sub @ np.linalg.pinv(frame)
        require(np.max(np.abs(C @ frame - sub)) < 1e-8, "Initial point outside a chart block.")
        xs.append(np.linalg.solve(C[:, :k], C[:, k:]))
        off += k
    return xs


def search(data):
    rng = np.random.default_rng(data.get("seed", 129))
    p, q = data["shape"]
    parts = []
    for b in data["blocks"]:
        base = _array(b["base"], p, q)
        directions = _array(b["directions"], p, q)
        full = np.vstack((base, directions))
        require(
            np.linalg.matrix_rank(full, tol=1e-9) == len(full),
            "Choose transverse directions within each block.",
        )
        parts.append((base, directions))
    d = sum(len(b) for b, _ in parts)
    require(
        d <= min(6, p * q - 1) and np.linalg.matrix_rank(np.vstack([b for b, _ in parts]), tol=1e-9) == d,
        "Need at most six independent base matrices.",
    )
    trials, steps = data.get("trials", 1), data.get("steps", 8)
    require(trials * steps <= 180, "At most 180 solver steps across trials.")
    initial = _array(data["initial"], p, q) if "initial" in data else None
    require(
        initial is None or (len(initial) == d and not data.get("random_start")),
        "Supply one initial row per base row and disable random_start.",
    )
    gauge = data.get("gauge_free", False)
    if gauge:
        rechart(np.vstack([b for b, _ in parts]), parts, True)

    def mixed(A):
        return np.linalg.qr(rng.normal(size=(len(A), len(A))) + 1j * rng.normal(size=(len(A), len(A))))[0] @ A

    trials_out = []
    best = None
    with np.errstate(all="raise", under="ignore"):
        try:
            for _ in range(trials):
                trial = parts
                if data.get("rotate"):
                    if gauge:
                        (k, D), (m, V) = parts
                        alt = mixed(D)
                        trial = [(mixed(k), alt), (mixed(m), np.vstack([mixed(V[: -len(D)]), alt]))]
                    else:
                        trial = []
                        for b, D in parts:
                            frame = mixed(np.vstack([b, D]))
                            trial.append((frame[: len(b)], frame[len(b) :]))
                xs = None
                if initial is not None:
                    xs = rechart(initial, trial, gauge)
                    require(all(np.max(np.abs(x)) < 1e8 for x in xs), "Ill-conditioned recharting.")
                elif not data.get("random_start"):
                    xs = [np.zeros((len(b), len(D)), dtype=complex) for b, D in trial]
                report, B0, B = run(trial, rng, Xs=xs, iters=steps, p=p, q=q)
                require(np.all(np.isfinite(B)) and np.max(np.abs(B)) < 1e10, "Divergent chart.")
                report["numerical_hit"] = report["smin"] > 1e-4 and report["rho"] < 1e-6
                trials_out.append(report.copy())
                if best is None or (not report["numerical_hit"], report["rho"]) < (
                    not best["numerical_hit"],
                    best["rho"],
                ):
                    best = report
                    for key, value in (("basis", B), ("initial", B0)):
                        best[key] = [[[float(z.real), float(z.imag)] for z in row] for row in value]
            best["trials"] = trials_out
            return best
        except (np.linalg.LinAlgError, FloatingPointError):
            require(False, "Numerical failure on supplied chart.")


def diagnose(data):
    B = _array(data["basis"], 4, 4)
    return {"rho": rho(B), "smin": smin(B), "sampled_dimensions": analyse(B, np.random.default_rng(145))}


real = {"type": "number", "minimum": -1000, "maximum": 1000}
row = vector({"anyOf": [real, vector(real, 2)]}, 4, 16)
chart = schema(
    {
        "shape": vector(integer(2, 4), 2),
        "blocks": vector(obj(base=vector(row, 1, 6), directions=vector(row, 1, 14)), 1, 3),
        "seed": integer(0, 100000000),
        "steps": integer(1, 120),
        "trials": integer(1, 8),
        "initial": vector(row, 1, 6),
        "gauge_free": {"type": "boolean"},
        "rotate": {"type": "boolean"},
        "random_start": {"type": "boolean"},
    },
    "blocks",
    "shape",
)
a = [1, -1] + [0] * 14
b = [0, 0, 1, -1] + [0] * 12
c = [0] * 4 + a[:12]
example = {"shape": [4, 4], "blocks": [{"base": [a], "directions": [b, c]}], "steps": 4, "random_start": True}
ROUTES = {
    "l_gct_086_level_spaces_086_check": (
        "level_exact",
        "Check sigma_k on the full linear span of a list of integer matrices by exact polynomial expansion.",
        obj(basis=vector(vector(vector(integer(-100, 100), 2, 5), 2, 5), 1, 6)),
        exact,
        {"basis": [[[1, -1], [0, 0]]]},
    ),
    "l_gct_086_sqrt2_45_bethe_check": (
        "bethe_blocks",
        "Exact permanent and Bethe product for a direct sum of nonnegative 2x2 integer blocks.",
        obj(blocks=vector(vector(vector(integer(0, 100000), 2), 2), 1, 32)),
        bethe,
        {"blocks": [[[1, 1], [1, 1]], [[3, 1], [1, 2]]]},
    ),
    "l_gct_086_search_ls5_analyse": (
        "level_geometry",
        "Sampled tangent, first-order extension and intersections for 4x4 sum-zero independent basis matrices, flattened row-major. Interpret dimensions only near a level space.",
        obj(basis=vector(row, 1, 6)),
        diagnose,
        {"basis": [a, b]},
    ),
}
for suffix in ("blocks_diag", "blocks_r", "diag_ratio", "diag_track", "ls6_campaign", "lsfind", "rerun_rot"):
    trial = {**example}
    if suffix in ("blocks_r", "blocks_diag"):
        trial["blocks"] = [{"base": [a], "directions": [c]}, {"base": [b], "directions": [c]}]
        trial["gauge_free"] = suffix == "blocks_r"
    if suffix == "ls6_campaign":
        trial["trials"] = 3
    if suffix == "rerun_rot":
        trial.update(initial=[a], rotate=True, random_start=False, trials=2)
    ROUTES["l_gct_086_search_" + suffix] = (
        "level_chart",
        "Run damped complex least squares from arbitrary user-defined sum-zero matrix charts. Each block spans base + X @ directions, flattened row-major with numbers or [real,imag]. Optional recharting of an initial basis, gauge-free coordinates, chart rotations and multiple starts (trials x steps <= 180).",
        chart,
        search,
        trial,
    )
