#!/usr/bin/env python3
"""Independent check of the base signed LCS (k = 1) and of the finite facts
used in the lower-bound proofs.  Standard library + NumPy, single-threaded.

Usage:  python3 -B poly_check.py      (prints a report, raises on failure)
The function check_poly_lcs() can be pasted into a checks.py module; it
needs only the constants and helpers defined in this file.
"""
import os
for _v in ("OMP_NUM_THREADS", "OPENBLAS_NUM_THREADS", "MKL_NUM_THREADS",
           "VECLIB_MAXIMUM_THREADS", "NUMEXPR_NUM_THREADS"):
    os.environ.setdefault(_v, "1")
import base64, hashlib, itertools, json, time, zlib
import numpy as np

# ---------------------------------------------------------------------------
# Data.  SEED_BLOB is zlib+base64 of the 25,898-byte seed file (SHA-256
# 96bd8f6f...1757).  It holds the 1,084 seed triples (lists scalar, mixed,
# frames), the axis of every label (-1 = plain), the witness sign bits
# 'minus', the 25 integer direction vectors, the 25 two-qubit codes 'aux',
# their sign bits 'flip', and the ten columns of the linear map T.
# ---------------------------------------------------------------------------
SEED_SHA256 = "96bd8f6fe8d9863c8ef3ba31082682a9f42e24fdc0c1c1945ff25c28e1381757"
SEED_BLOB = """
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
"""

# Constants quoted verbatim from the formal development; every one of them is
# recomputed independently below and compared.
SPINE = [1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 362, 134]
BOXES = [(1, 4, 16, 2), (1, 4, 17, 8), (1, 4, 17, 32), (1, 5, 17, 128), (1, 4, 17, 256),
         (2, 4, 18, 8), (2, 6, 18, 128), (2, 4, 18, 512), (2, 4, 18, 362), (2, 6, 16, 134),
         (4, 1, 2, 16), (4, 3, 5, 128), (4, 1, 6, 134), (8, 3, 17, 16), (8, 4, 17, 256),
         (8, 7, 32, 134), (16, 2, 12, 32), (16, 3, 13, 128), (16, 2, 17, 256), (16, 1, 12, 512),
         (16, 1, 12, 362), (32, 4, 19, 512), (64, 1, 8, 512), (128, 6, 131, 256),
         (256, 4, 19, 362), (256, 6, 129, 134), (512, 1, 8, 362), (512, 1, 12, 134)]
PAIRS = [(1, 4), (1, 16), (1, 64), (1, 512), (1, 362), (1, 134), (2, 4), (2, 16), (2, 32),
         (2, 64), (2, 256), (4, 8), (4, 32), (4, 64), (4, 256), (4, 512), (4, 362), (8, 32),
         (8, 64), (8, 128), (8, 512), (8, 362), (16, 64), (16, 134), (32, 64), (32, 128),
         (32, 256), (32, 362), (32, 134), (64, 128), (64, 256), (64, 362), (64, 134),
         (128, 512), (128, 362), (128, 134), (256, 512), (362, 134)]
J_ROWS = [426, 3721, 2192, 2323, 1964, 529, 512, 279, 3225, 3186, 786, 782]
LEFT6 = [[1], [2], [5], [6], [8], [3, 10]]
RIGHT6 = [[0, 3, 4, 11], [3, 7], [0, 3, 7, 11], [4, 9, 11], [0, 4, 11], [7, 11]]
BRIDGE_IDS = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23,
              24, 25, 26, 27, 29, 30, 31, 32, 33, 36, 687, 702, 716, 745, 761, 775, 792, 807, 855]
DEPENDENCY = [4, 20, 42, 47, 57, 67, 70, 90, 104, 105, 174, 182, 184, 187, 198, 219, 227, 255,
              268, 271, 292, 294, 295, 366, 370, 402, 403, 410, 421, 447]
CHARGE = 47559244512241112213
POLY_SHA256 = {  # SHA-256 of the uncompressed text encoding, from the release
    1: "4a37542338d95510c0b82d0c10ca424ade2f9d5cc434f49a4d9bcbfb8e5b9b0d",
    2: "d509294bdecee2c08ef79acd56b37918f1421e296e5f17f4df4095bb7540e2b1",
    3: "e30bfbbfa7fcdd489dac62b1c6a10beda5d0b7097b11b42b80d21037fd5c834a"}


# ----------------------------------------------------------------- F_2 tools
def popcount(x):
    return bin(x).count("1")


def f2_rank(vectors):
    basis = {}
    for v in vectors:
        while v:
            h = v.bit_length()
            if h not in basis:
                basis[h] = v
                break
            v ^= basis[h]
    return len(basis)


def f2_consistent(rows, nvars):
    """rows: list of (mask, bit).  True iff the affine system is solvable."""
    piv = {}
    for m, b in rows:
        v = m | (b << nvars)            # augmented column at position nvars
        while v & ((1 << nvars) - 1):
            h = (v & ((1 << nvars) - 1)).bit_length()
            if h not in piv:
                piv[h] = v
                break
            v ^= piv[h]
        else:
            if v:                       # 0 = 1
                return False
    return True


def omega(a, b):
    """Symplectic form on F_2^(2m): bit 2j = X part, bit 2j+1 = Z part."""
    m = 0x5555555555555555
    dual = ((a & m) << 1) | ((a >> 1) & m)
    return popcount(dual & b) & 1


def alt_rank(vectors, form):
    """F_2 rank of the Gram matrix of an alternating form on given vectors."""
    rows = [sum(form(x, y) << j for j, y in enumerate(vectors)) for x in vectors]
    return f2_rank(rows)


# ------------------------------------------------------------- Pauli algebra
def mm(*Ms):
    """Matrix product.  Some macOS BLAS builds raise spurious floating-point
    warnings in complex matmul; results are checked to be finite instead."""
    with np.errstate(all="ignore"):
        P = Ms[0]
        for M in Ms[1:]:
            P = P @ M
    assert np.all(np.isfinite(P))
    return P


_I2 = np.eye(2, dtype=complex)
_X = np.array([[0, 1], [1, 0]], dtype=complex)
_Z = np.array([[1, 0], [0, -1]], dtype=complex)
_Y = np.array([[0, -1j], [1j, 0]], dtype=complex)
_ONE = [_I2, _X, _Z, _Y]               # code c = xbit + 2*zbit


def pauli_word(w, nq):
    m = np.array([[1]], dtype=complex)
    for j in range(nq):
        m = np.kron(m, _ONE[(w >> (2 * j)) & 3])
    return m


def spin(n):
    s = n[0] * _X + n[1] * _Y + n[2] * _Z
    return s / np.sqrt(float(n[0] ** 2 + n[1] ** 2 + n[2] ** 2))


def is_signed_pauli(M, nq):
    """True iff M = +-1 times a tensor product of Hermitian Paulis on nq qubits."""
    d = 1 << nq
    rows, cols = np.nonzero(np.abs(M) > 1e-12)
    if len(rows) != d or sorted(rows.tolist()) != list(range(d)):
        return False
    perm = dict(zip(rows.tolist(), cols.tolist()))
    xmask = perm[0]                      # X pattern in basis-index bits
    if any(perm[r] != r ^ xmask for r in range(d)):
        return False
    D = np.array([M[r, r ^ xmask] for r in range(d)])
    if not np.all(np.isin(np.round(D, 12), [1, -1, 1j, -1j])):
        return False
    zmask = sum(1 << j for j in range(nq) if abs(D[1 << j] / D[0] + 1) < 1e-9)
    ok = all(abs(D[r] - D[0] * (-1) ** popcount(r & zmask)) < 1e-9 for r in range(d))
    return ok and np.allclose(M, M.conj().T)


# -------------------------------------------------------- the base system
def load_seed():
    raw = zlib.decompress(base64.b64decode("".join(SEED_BLOB.split())))
    assert hashlib.sha256(raw).hexdigest() == SEED_SHA256
    return json.loads(raw)


class Base:
    """The 1,201-variable, 1,290-equation system and the data of its witnesses."""

    def __init__(self, D):
        self.D = D
        self.scalar = [tuple(r) for r in D["scalar"]]
        self.mixed = [tuple(r) for r in D["mixed"]]
        self.frames = [tuple(r) for r in D["frames"]]
        self.seed = self.scalar + self.mixed + self.frames
        self.axis = D["axis"]
        cols = D["transform"]
        self.T = [0] * 1024
        for x in range(1024):
            for i in range(10):
                if x >> i & 1:
                    self.T[x] ^= cols[i]
        self.plain = [x for x in range(1, 1024) if self.axis[x] == -1]

    def kappa(self, x, y):              # address pairing omega(Tx, Ty)
        return omega(self.T[x & 1023], self.T[y & 1023])

    def Q(self, x):                     # number of Y letters mod 2
        return popcount(x & (x >> 1) & 0x155) & 1

    def lam(self, x):                   # the lift F_2^10 -> F_2^12
        return x | (self.Q(x) << 10) | (self.Q(self.T[x]) << 11)

    # witness exchange bit on two original labels (identical for both witnesses
    # on the pairs used to choose gadgets: one label plain, or a frame pair)
    def witness_sign(self, x, y):
        i, j = self.axis[x], self.axis[y]
        if i < 0 or j < 0 or i == j:
            return self.kappa(x, y)
        return self.kappa(x, y) ^ 1

    def build_extension(self):
        """Signed extension: one positive triple per commuting spine pair, one
        3x3 square per anticommuting spine pair (rule of the construction)."""
        R = self.plain
        chosen = [(x, y) for x, y in itertools.combinations(R, 2) if self.kappa(x, y)]
        rows, pairs, boxes, fresh = [], [], [], 1024
        for a, d in itertools.combinations(SPINE, 2):
            if not self.witness_sign(a, d):
                rows.append(((a, d, fresh), 0))
                pairs.append((a, d))
                fresh += 1
            else:
                b, c = next((b, c) for b, c in chosen if len({a, b, c, d}) == 4 and
                            not any(self.kappa(u, v) for u in (a, d) for v in (b, c)))
                e, f, g, h, j = range(fresh, fresh + 5)
                fresh += 5
                rows += [((a, b, e), 0), ((c, d, f), 0), ((g, h, j), 0),
                         ((a, c, g), 0), ((b, d, h), 0), ((e, f, j), 1)]
                boxes.append((a, b, c, d))
        self.ext_rows, self.pairs, self.boxes, self.nvars = rows, pairs, boxes, fresh - 1
        self.rows = [(r, 0) for r in self.seed] + rows

    def bridges(self):
        """Greedy choice of seed rows whose letters generate all labels."""
        t, ids = set(), []
        for i, r in enumerate(self.seed):
            if len(set(r) - t) > 1:
                ids.append(i)
                t.update(r)
                while True:
                    n = len(t)
                    self.close_once(t)
                    if n == len(t):
                        break
        return ids

    def close_once(self, t):
        for r in self.seed:
            if len(set(r) - t) == 1:
                t.update(r)

    def k_fold_rows(self, k):
        N = self.nvars
        br = [self.seed[i] for i in BRIDGE_IDS]
        for i in range(k):
            for r, p in self.rows:
                yield tuple(v + i * N for v in r), p
        for j in range(k):
            for i in range(j):
                for r in br:
                    for s in br:
                        yield tuple(v + i * N for v in r) + tuple(v + j * N for v in s), 0


def encode(rows):
    h = hashlib.sha256()
    n = 0
    for r, p in rows:
        h.update((" ".join(map(str, r + (p,))) + "\n").encode("ascii"))
        n += 1
    return h.hexdigest(), n


# --------------------------------------------------------------- witnesses
class Witness:
    def __init__(self, base, kind):
        self.b, self.kind = base, kind
        D = base.D
        self.dim = 64 if kind == "spin" else 128
        self.second = {-1: np.eye(2 if kind == "spin" else 4, dtype=complex)}
        for i in range(25):
            if kind == "spin":
                self.second[i] = spin(D["directions"][i])
            else:
                a = D["aux"][i]
                self.second[i] = np.kron(_ONE[a & 3], _ONE[(a >> 2) & 3])
        self.fresh = {}

    def original(self, x):
        b = self.b
        i = b.axis[x]
        neg = b.D["minus"][x]
        if self.kind == "pauli" and i >= 0:
            neg ^= b.D["flip"][i]
        M = np.kron(pauli_word(b.T[x], 5), self.second[i])
        return -M if neg else M

    def value(self, v):
        return self.original(v) if v < 1024 else self.fresh[v]

    def define_fresh(self):
        """Auxiliary variables are the products prescribed by their rows."""
        todo = [r for r, p in self.b.ext_rows if p == 0 and r[2] >= 1024]
        while todo:                     # (g,h,j) waits until g and h exist
            rest = []
            for x, y, z in todo:
                if z in self.fresh:
                    continue
                if (x < 1024 or x in self.fresh) and (y < 1024 or y in self.fresh):
                    self.fresh[z] = mm(self.value(x), self.value(y))
                else:
                    rest.append((x, y, z))
            assert len(rest) < len(todo)
            todo = rest


def check_witness(base, kind):
    W = Witness(base, kind)
    W.define_fresh()
    exact = kind == "pauli"
    eq = (lambda A, B: np.array_equal(A, B)) if exact else (lambda A, B: np.allclose(A, B, atol=1e-10))
    Id = np.eye(W.dim, dtype=complex)
    for v in range(1, base.nvars + 1):
        M = W.value(v)
        assert eq(M, M.conj().T), (kind, "not Hermitian", v)
        assert eq(mm(M, M), Id), (kind, "not an involution", v)
        if exact:
            assert is_signed_pauli(M, 7), (kind, "not a signed Pauli tensor", v)
    for r, p in base.rows:
        Ms = [W.value(v) for v in r]
        for A, B in itertools.combinations(Ms, 2):
            assert eq(mm(A, B), mm(B, A)), (kind, "noncommuting pair in row", r)
        P = mm(*Ms)
        assert eq(P, -Id if p else Id), (kind, "wrong product sign", r, p)
    return W


# ------------------------------------------------------------- main check
def check_poly_lcs(verbose=True):
    """Rebuild the k=1 system, verify both witnesses on every equation with dense
    matrices, and verify the finite facts F1-F12 used by the lower bounds.
    Raises AssertionError on any failure; returns the list of report lines."""
    t0 = time.time()
    out = []

    def say(s):
        out.append(s)
        if verbose:
            print(s, flush=True)

    D = load_seed()
    B = Base(D)
    S = B.seed
    # --- 1. the seed: shape of the rows -----------------------------------
    assert (len(B.scalar), len(B.mixed), len(B.frames)) == (687, 381, 16)
    assert len({frozenset(r) for r in S}) == 1084
    assert {x for r in S for x in r} == set(range(1, 1024))
    assert all(x ^ y == z and len({x, y, z}) == 3 for x, y, z in S)
    ax = B.axis
    assert all(ax[x] == ax[y] == ax[z] == -1 for x, y, z in B.scalar)
    assert all(ax[x] == ax[y] >= 0 and ax[z] == -1 for x, y, z in B.mixed)
    assert all(len({ax[x], ax[y], ax[z]}) == 3 and min(ax[x], ax[y], ax[z]) >= 0
               for x, y, z in B.frames)
    assert len(B.plain) == 698 and set(ax[1:]) == set(range(-1, 25))
    assert all(ax[1:].count(a) == 13 for a in range(25))
    assert all(ax[x] == -1 for x in SPINE[:10]) and (362, 134, 492) == B.frames[0]
    say("seed: 1084 triples {x,y,x^y} on labels 1..1023; 687 scalar, 381 mixed, 16 frame rows; "
        "698 plain labels, 25 axes")

    # --- 2. rebuild the signed extension and the k-fold files --------------
    B.build_extension()
    assert B.pairs == PAIRS and B.boxes == BOXES
    assert B.nvars == 1201 and len(B.rows) == 1290 and sum(p for _, p in B.rows) == 28
    assert {v for r, _ in B.rows for v in r} == set(range(1, 1202))
    assert B.bridges() == BRIDGE_IDS
    for k in (1, 2, 3):
        h, n = encode(B.k_fold_rows(k))
        assert n == 1290 * k + 1764 * k * (k - 1) // 2
        assert h == POLY_SHA256[k], ("file hash", k)
    say("system: 1201 variables, 1290 equations (28 odd); 38 positive pair rows + 28 squares "
        "rebuilt by rule = formal lists; k=1,2,3 encodings match release SHA-256")

    # --- 3. classical (dimension 1) solutions do not exist ------------------
    masks = [(sum(1 << (v - 1) for v in r), p) for r, p in B.rows]
    assert not f2_consistent(masks, 1201)
    sq = [i for i, (r, p) in enumerate(B.rows) if p == 1]
    for i in sq:                          # each square's six rows alone are inconsistent
        assert not f2_consistent(masks[i - 5:i + 1], 1201)
    say("F_2: whole system inconsistent (no 1-dim solution); each square's six rows alone are"
        " inconsistent (each variable twice, right sides sum to 1)")

    # --- 4. the two witnesses, every equation, dense matrices --------------
    Wp = check_witness(B, "pauli")
    say("128-dim witness: all 1201 variables Hermitian involutions and signed 7-qubit Pauli "
        "tensors; all 1290 rows commute pairwise with product (-1)^b I (exact)")
    Ws = check_witness(B, "spin")
    say("64-dim witness: all 1201 variables Hermitian involutions; all 1290 rows commute "
        "pairwise with product (-1)^b I (tol 1e-10)")
    # negative control: one wrong sign bit is detected
    D2 = json.loads(json.dumps(D))
    D2["minus"][485] ^= 1
    B2 = Base(D2)
    B2.build_extension()
    try:
        check_witness(B2, "pauli")
        raise RuntimeError("negative control not detected")
    except AssertionError as e:
        say(f"negative control: flipping the sign of label 485 breaks row {e.args[0][2]}")
    # the 64-dim witness is not central
    x = next(v for v in range(1, 1024) if ax[v] == 0)
    y = next(v for v in range(1, 1024) if ax[v] == 1)
    A, Bm = Ws.original(x), Ws.original(y)
    C = mm(A, Bm, A, Bm)
    assert not np.allclose(mm(A, C), mm(C, A))
    say(f"64-dim witness not central: C = A B A B for labels {x},{y} does not commute with A")

    # --- 5. unitary lower bound data: forced spine signs --------------------
    J = {}
    for a, d in PAIRS:
        J[(a, d)] = 0
    for a, b, c, d in BOXES:
        J[(a, d)] = 1
    assert sorted(J) == sorted(itertools.combinations(SPINE, 2))
    Jm = [[0] * 12 for _ in range(12)]
    for (a, d), s in J.items():
        i, j = SPINE.index(a), SPINE.index(d)
        Jm[i][j] = Jm[j][i] = s
    Jrows = [sum(Jm[i][j] << j for j in range(12)) for i in range(12)]
    assert Jrows == J_ROWS and f2_rank(Jrows) == 12
    form = lambda l, r: sum(Jm[i][j] for i in l for j in r) % 2
    assert all(form(LEFT6[i], LEFT6[j]) == 0 and form(LEFT6[i], RIGHT6[j]) == (i == j)
               for i in range(6) for j in range(6))
    for W in (Ws, Wp):
        for (a, d), s in J.items():
            M, N = W.original(a), W.original(d)
            assert np.allclose(mm(M, N), (-1) ** s * mm(N, M))
    say("spine: forced sign matrix J (38 zeros from pair rows, 28 ones from squares) has F_2-rank 12;"
        " six commuting words with dual flips verified; both witnesses realise J")

    # --- 6. cross-copy commutation: bridge closure --------------------------
    t = {x for i in BRIDGE_IDS for x in S[i]}
    sizes = [len(t)]
    for _ in range(13):
        B.close_once(t)
        sizes.append(len(t))
    assert sizes == [93, 156, 261, 429, 595, 723, 816, 870, 918, 969, 996, 1012, 1022, 1023]
    say(f"bridges: 42 triples, 93 letters; closure under seed rows reaches all 1023 labels {sizes}")

    # --- 7. central lower bound data ---------------------------------------
    kap = B.kappa
    assert f2_rank([B.T[1 << i] for i in range(10)]) == 10
    assert alt_rank([1 << i for i in range(10)], kap) == 10          # kappa nondegenerate
    assert all(kap(x, y) == 0 for x, y, z in B.scalar + B.mixed)
    assert all(kap(x, z) == 0 and kap(y, z) == 0 for x, y, z in B.mixed)
    assert all(kap(u, v) == 1 for r in B.frames for u, v in itertools.combinations(r, 2))
    lam = B.lam
    assert all(lam(x) ^ lam(y) == lam(z) for x, y, z in B.scalar + B.mixed)
    P = B.plain
    pidx = {x: i for i, x in enumerate(P)}
    inc = [(1 << pidx[x]) | (1 << pidx[y]) | (1 << pidx[z]) for x, y, z in B.scalar]
    assert f2_rank(inc) == 686 and f2_rank([lam(x) for x in P]) == 12
    # the unique incidence dependency among scalar rows
    piv, dep = {}, None
    for j, v in enumerate(inc):
        src = 1 << j
        while v:
            h = v.bit_length()
            if h not in piv:
                piv[h] = (v, src)
                break
            v ^= piv[h][0]
            src ^= piv[h][1]
        else:
            dep = [i for i in range(687) if src >> i & 1]
    assert dep == DEPENDENCY
    word = [x for i in dep for x in S[i]]
    assert all(word.count(x) % 2 == 0 for x in set(word)) and len(word) == 90

    def cell(i, j):
        return i * (23 - i) // 2 + j - i - 1

    def wedge(u, v):
        w = 0
        for i in range(12):
            for j in range(i + 1, 12):
                if ((u >> i & 1) & (v >> j & 1)) ^ ((v >> i & 1) & (u >> j & 1)):
                    w ^= 1 << cell(i, j)
        return w
    charge = 0
    for q in range(len(word)):
        for p in range(q):
            if word[p] > word[q]:
                charge ^= wedge(lam(word[p]), lam(word[q]))
    assert charge == CHARGE
    lines = [wedge(lam(x), lam(y)) for x, y, z in B.scalar]
    Kvec = sum(kap(1 << i, 1 << j) << cell(i, j) for i in range(12) for j in range(i + 1, 12))
    assert f2_rank(lines) == 64 and f2_rank(lines + [charge]) == 65 and Kvec
    assert all(popcount(Kvec & w) % 2 == 0 for w in lines + [charge])
    say("scalar part: incidence rank 686 on 698 plain labels, lift rank 12; unique dependency = the"
        " 30 formal rows, every letter even, inversion charge = formal value; row wedges rank 64,"
        " +charge rank 65 in Lambda^2 F_2^12; annihilator = {0, K}")
    for i in range(25):
        G = [x for x in range(1, 1024) if ax[x] == i]
        E = [(x, y, z) for x, y, z in B.mixed if ax[x] == i]
        assert f2_rank([(1 << x) | (1 << y) for x, y, z in E]) == len(G) - 1   # connected
        assert f2_rank([lam(z) for x, y, z in E]) == 12
    say("mixed rows: on each of the 25 axes the mixed edges connect all labels and their plain"
        " lifts span F_2^12")
    edges = {tuple(sorted((ax[u], ax[v]))) for r in B.frames for u, v in itertools.combinations(r, 2)}
    assert len(edges) == 48 and {i for e in edges for i in e} == set(range(25))
    nbr = {i: {j for e in edges for j in e if i in e and j != i} for i in range(25)}

    def colorable(col):
        if len(col) == 25:
            return True
        i = max((v for v in range(25) if v not in col),
                key=lambda v: (len({col[u] for u in nbr[v] if u in col}), len(nbr[v])))
        return any(colorable({**col, i: c}) for c in range(3)
                   if all(col.get(u) != c for u in nbr[i]))
    assert not colorable({})
    for drop in range(16):                # every frame is needed
        e2 = {tuple(sorted((ax[u], ax[v]))) for j, r in enumerate(B.frames) if j != drop
              for u, v in itertools.combinations(r, 2)}
        nb2 = {i: {j for e in e2 for j in e if i in e and j != i} for i in range(25)}
        nbr, saved = nb2, nbr
        assert colorable({})
        nbr = saved
    say("frames: 16 orthogonal triples give a graph on the 25 axes with 48 edges; it has no proper"
        " 3-colouring (exhaustive search); deleting any one frame makes it 3-colourable")
    dirs, aux = D["directions"], D["aux"]
    dot = lambda u, v: sum(p * q for p, q in zip(u, v))
    assert all(dot(n, n) > 0 for n in dirs) and all(0 < a < 16 for a in aux)
    assert all(dot(dirs[a], dirs[b]) == 0 and omega(aux[a], aux[b]) == 1 for a, b in edges)
    say("frames: on every edge the two direction vectors are orthogonal and the two-qubit codes"
        " anticommute (witness side)")
    assert ax[16] == -1 and (1, 4, 16, 2) in BOXES
    # exchange rank of the 128 witness on the original labels = 14 (tight)
    phi = [B.T[x] | ((D["aux"][ax[x]] if ax[x] >= 0 else 0) << 10) for x in range(1, 1024)]
    assert f2_rank(phi) == 14 and alt_rank([1 << i for i in range(14)], omega) == 14
    say("128 witness: original labels map onto F_2^14 with nondegenerate form (7 qubits, tight);"
        " label 16 is plain and (1,4,16,2) is a square, so 16 anticommutes with 4 in every solution")
    say(f"ALL CHECKS PASSED in {time.time() - t0:.1f} s")
    return out


if __name__ == "__main__":
    check_poly_lcs()
