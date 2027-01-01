"""bellcore.py -- exact core for the quadratic Bell-constraint checks (bellrig dossier).

Written independently of the manuscript's script. Everything is exact: amplitudes live in
the cyclotomic integers Z[zeta_24] (which contain i, omega = e^{2 pi i/3}, zeta_8 and sqrt2,
sqrt3); Boolean functions are truth tables stored as Python ints; linear algebra is over F2.

Conventions used here (ours; stated once, checked against the sources in the scripts):
  * n qubits, computational index j in [0, 2^n), qubit 0 = most significant bit (kron order).
  * Pauli label v = (x, z): x, z are n-bit masks on the computational index.
    Packed label v = (x << n) | z.   P_v = i^{x.z} X^x Z^z  (Hermitian).
  * [u, v] = x_u.z_v + z_u.x_v (mod 2);  kappa(v) = x.z (mod 2) = parity of Y factors.
  * |Phi_v> = (P_v (x) I)|Phi+>,  |Phi+> = d^{-1/2} sum_j |j>|j>.
  * Identical-copy law (ID):   b(v) = |<Phi_v| psi (x) psi >|^2      = |psi^T P_v psi|^2 / d.
  * Conjugated-copy law (CJ):  b(v) = |<Phi_v| psi (x) conj(psi) >|^2 = |psi^dag P_v psi|^2 / d.
  * A degree-<=2 Boolean polynomial f is "exact" for a state if f = 0 on supp(b).
  * Polar form B_f(u,v) = f(u+v)+f(u)+f(v)+f(0);  T_f = J B_f  (J = matrix of [.,.]).
"""
from itertools import combinations

# ----------------------------------------------------------------------------------------
# Z[zeta_24]:  elements are 8-tuples of ints (coefficients of 1, z, ..., z^7),
# reduced modulo Phi_24(x) = x^8 - x^4 + 1, i.e. x^8 = x^4 - 1.
# ----------------------------------------------------------------------------------------
DEG = 8
ZERO = (0,) * DEG
ONE = (1,) + (0,) * (DEG - 1)


def cmul(a, b):
    if a == ZERO or b == ZERO:
        return ZERO
    p = [0] * (2 * DEG - 1)
    for i, ai in enumerate(a):
        if ai:
            for j, bj in enumerate(b):
                if bj:
                    p[i + j] += ai * bj
    for k in range(2 * DEG - 2, DEG - 1, -1):
        c = p[k]
        if c:
            p[k] = 0
            p[k - 4] += c
            p[k - 8] -= c
    return tuple(p[:DEG])


def cadd(a, b):
    return tuple(x + y for x, y in zip(a, b))


def csub(a, b):
    return tuple(x - y for x, y in zip(a, b))


def cneg(a):
    return tuple(-x for x in a)


def cscale(a, s):
    return tuple(s * x for x in a)


def _build_powers():
    z = (0, 1, 0, 0, 0, 0, 0, 0)
    pw = [ONE]
    for _ in range(23):
        pw.append(cmul(pw[-1], z))
    assert cmul(pw[23], z) == ONE  # zeta^24 = 1
    return pw


POW = _build_powers()            # POW[k] = zeta_24^k
I_UNIT = POW[6]                  # i
OMEGA = POW[8]                   # e^{2 pi i / 3}
ZETA8 = POW[3]                   # e^{i pi / 4}
_CONJ_BASIS = [POW[(24 - k) % 24] for k in range(DEG)]


def cconj(a):
    out = ZERO
    for k, ak in enumerate(a):
        if ak:
            out = cadd(out, cscale(_CONJ_BASIS[k], ak))
    return out


def cint(m):
    return (m,) + (0,) * (DEG - 1)


def gauss(re, im=0):
    """Gaussian integer re + i*im as a field element."""
    return cadd(cint(re), cscale(I_UNIT, im))


IPOW = [ONE, I_UNIT, cint(-1), cneg(I_UNIT)]   # i^k


def is_zero(a):
    return a == ZERO


def is_real(a):
    return cconj(a) == a


def cstr(a):
    """Readable form: sum of c_k z^k (z = zeta_24)."""
    terms = [f"{c}*z^{k}" if k else f"{c}" for k, c in enumerate(a) if c]
    return " + ".join(terms) if terms else "0"


def to_complex(a):
    import cmath
    z = cmath.exp(2j * cmath.pi / 24)
    return sum(c * z ** k for k, c in enumerate(a))


# ----------------------------------------------------------------------------------------
# Paulis, labels, symplectic form
# ----------------------------------------------------------------------------------------
def popcount(k):
    return bin(k).count("1")


def lab(x, z, n):
    return (x << n) | z


def xz(v, n):
    return v >> n, v & ((1 << n) - 1)


def symp(u, v, n):
    xu, zu = xz(u, n)
    xv, zv = xz(v, n)
    return (popcount(xu & zv) + popcount(zu & xv)) & 1


def kappa(v, n):
    x, z = xz(v, n)
    return popcount(x & z) & 1


def kappa_A(v, n, A):
    """sum_{q in A} x_q z_q for a set A of qubits (qubit q <-> index bit n-1-q)."""
    x, z = xz(v, n)
    m = 0
    for q in A:
        m |= 1 << (n - 1 - q)
    return popcount(x & z & m) & 1


def pauli_name(v, n):
    x, z = xz(v, n)
    s = ""
    for q in range(n):
        b = n - 1 - q
        s += "IZXY"[((x >> b) & 1) * 2 + ((z >> b) & 1)]
    return s


def pauli_from_name(name):
    n = len(name)
    x = z = 0
    for q, ch in enumerate(name):
        b = n - 1 - q
        if ch in "XY":
            x |= 1 << b
        if ch in "ZY":
            z |= 1 << b
    return lab(x, z, n)


def pauli_apply(v, psi, n):
    """P_v psi with P_v = i^{x.z} X^x Z^z (exact)."""
    x, z = xz(v, n)
    ph = IPOW[popcount(x & z) % 4]
    out = []
    for j in range(1 << n):
        k = j ^ x
        e = psi[k]
        if popcount(z & k) & 1:
            e = cneg(e)
        out.append(cmul(ph, e))
    return out


def bilinear(a, b):
    """a^T b (no conjugation)."""
    s = ZERO
    for x, y in zip(a, b):
        if x != ZERO and y != ZERO:
            s = cadd(s, cmul(x, y))
    return s


def sesq(a, b):
    """a^dag b."""
    s = ZERO
    for x, y in zip(a, b):
        if x != ZERO and y != ZERO:
            s = cadd(s, cmul(cconj(x), y))
    return s


def norm2(psi):
    return sesq(psi, psi)


def expectations(psi, n):
    """E[v] = psi^dag P_v psi (unnormalized, real)."""
    return [sesq(psi, pauli_apply(v, psi, n)) for v in range(1 << (2 * n))]


def amplitudes(psi, n, law):
    """ID: psi^T P_v psi ;  CJ: psi^dag P_v psi."""
    f = bilinear if law == "ID" else sesq
    return [f(psi, pauli_apply(v, psi, n)) for v in range(1 << (2 * n))]


def support_mask(psi, n, law):
    m = 0
    for v, a in enumerate(amplitudes(psi, n, law)):
        if a != ZERO:
            m |= 1 << v
    return m


def support_mask_range(basis, n, law):
    """Bell support of any mixed state whose range is span(basis):
    v is in the support iff some phi_k^T P_v phi_l (ID) / phi_k^dag P_v phi_l (CJ) is nonzero."""
    f = bilinear if law == "ID" else sesq
    m = 0
    for v in range(1 << (2 * n)):
        hit = False
        for a in basis:
            for b in basis:
                if f(a, pauli_apply(v, b, n)) != ZERO:
                    hit = True
                    break
            if hit:
                break
        if hit:
            m |= 1 << v
    return m


def stabilizer_labels(psi, n):
    """Nonzero labels u with P_u psi = +/- psi."""
    out = []
    neg = [cneg(e) for e in psi]
    for u in range(1, 1 << (2 * n)):
        w = pauli_apply(u, psi, n)
        if w == psi or w == neg:
            out.append(u)
    return out


def stabilizer_labels_range(basis, n):
    """Nonzero labels u such that span(basis) lies in one eigenspace of P_u."""
    out = []
    for u in range(1, 1 << (2 * n)):
        sign = None
        ok = True
        for b in basis:
            w = pauli_apply(u, b, n)
            if w == b:
                s = 1
            elif w == [cneg(e) for e in b]:
                s = -1
            else:
                ok = False
                break
            if sign is None:
                sign = s
            elif s != sign:
                ok = False
                break
        if ok:
            out.append(u)
    return out


# ----------------------------------------------------------------------------------------
# Boolean functions on V = F2^{2n} as truth tables (bit v of the int = f(v))
# ----------------------------------------------------------------------------------------
def tt_from_func(fun, n):
    t = 0
    for v in range(1 << (2 * n)):
        if fun(v) & 1:
            t |= 1 << v
    return t


def tt_eval(t, v):
    return (t >> v) & 1


def rm2_monomials(n):
    """Truth tables of 1, c_i, c_i c_j (i<j) in the label-bit coordinates c_i(v) = bit i of v."""
    D = 2 * n
    N = 1 << D
    full = (1 << N) - 1
    coord = []
    for i in range(D):
        coord.append(tt_from_func(lambda v, i=i: (v >> i) & 1, n))
    monos = [full] + coord[:]
    names = ["1"] + [f"c{i}" for i in range(D)]
    for i, j in combinations(range(D), 2):
        monos.append(coord[i] & coord[j])
        names.append(f"c{i}c{j}")
    return monos, names


def affine_tts(n):
    """Truth tables of the affine functions 1, c_0, ..., c_{2n-1} (used as multipliers)."""
    monos, _ = rm2_monomials(n)
    return monos[: 1 + 2 * n]


class F2Span:
    """Incremental F2 span of int-encoded vectors."""

    def __init__(self, vecs=()):
        self.piv = {}
        for v in vecs:
            self.add(v)

    def reduce(self, v):
        while v:
            p = v.bit_length() - 1
            if p in self.piv:
                v ^= self.piv[p]
            else:
                return v
        return 0

    def add(self, v):
        r = self.reduce(v)
        if r:
            self.piv[r.bit_length() - 1] = r
            return True
        return False

    def contains(self, v):
        return self.reduce(v) == 0

    @property
    def rank(self):
        return len(self.piv)

    def basis(self):
        return list(self.piv.values())


def kernel_on_support(supp, monos):
    """Basis (truth tables) of {f in span(monos) : f = 0 on supp}."""
    piv = {}
    kern = []
    for idx, m in enumerate(monos):
        vec = m & supp
        combo = 1 << idx
        while vec:
            p = vec.bit_length() - 1
            if p in piv:
                pv, pc = piv[p]
                vec ^= pv
                combo ^= pc
            else:
                piv[p] = (vec, combo)
                break
        if vec == 0:
            kern.append(combo)
    out = []
    for combo in kern:
        t = 0
        for idx in range(len(monos)):
            if (combo >> idx) & 1:
                t ^= monos[idx]
        out.append(t)
    return out


def span_elements(basis):
    """All elements of the F2 span of an independent list."""
    els = [0]
    for b in basis:
        els += [e ^ b for e in els]
    return els


# ----------------------------------------------------------------------------------------
# Polar form, T = J B, matrices over F2 as lists of row bitmasks
# ----------------------------------------------------------------------------------------
def polar_matrix(t, n):
    D = 2 * n
    f0 = tt_eval(t, 0)
    rows = [0] * D
    for i in range(D):
        for j in range(D):
            if i != j:
                u, w = 1 << i, 1 << j
                if tt_eval(t, u ^ w) ^ tt_eval(t, u) ^ tt_eval(t, w) ^ f0:
                    rows[i] |= 1 << j
    return rows


def J_matrix(n):
    """Matrix of [.,.] in label-bit coordinates: bit i (z-part, i<n) pairs with bit i+n (x-part)."""
    D = 2 * n
    rows = [0] * D
    for i in range(n):
        rows[i] = 1 << (i + n)
        rows[i + n] = 1 << i
    return rows


def matmul(A, B):
    out = []
    for ra in A:
        r = 0
        j = 0
        while ra:
            if ra & 1:
                r ^= B[j]
            ra >>= 1
            j += 1
        out.append(r)
    return out


def matvec(A, v):
    r = 0
    for i, row in enumerate(A):
        if popcount(row & v) & 1:
            r |= 1 << i
    return r


def T_of(t, n):
    return matmul(J_matrix(n), polar_matrix(t, n))


def is_idem(T):
    return matmul(T, T) == T


def is_zero_mat(T):
    return all(r == 0 for r in T)


def identity(D):
    return [1 << i for i in range(D)]


def image_set(T, n):
    return sorted({matvec(T, v) for v in range(1 << (2 * n))})


def classify_T(T, n):
    D = 2 * n
    I = identity(D)
    T2 = matmul(T, T)
    if is_zero_mat(T):
        return "zero"
    if T == I:
        return "identity"
    if T2 == T:
        return "projection"
    if is_zero_mat(T2):
        return "nilpotent"
    S = [a ^ b for a, b in zip(T, I)]
    if is_zero_mat(matmul(S, S)):
        return "shifted-nilpotent"
    if all(a ^ b ^ c == 0 for a, b, c in zip(T2, T, I)):
        return "T2+T+I=0"
    return "other"


# ----------------------------------------------------------------------------------------
# Symplectic (nondegenerate) subspaces and their partial-swap polynomials
# ----------------------------------------------------------------------------------------
def span_of(gens):
    s = {0}
    for g in gens:
        s |= {e ^ g for e in s}
    return frozenset(s)


def perp(W, n):
    return frozenset(v for v in range(1 << (2 * n)) if all(symp(v, w, n) == 0 for w in W))


def nondegenerate_subspaces(n):
    """All nondegenerate subspaces for n <= 3: {0}, V, planes and (n=3) perps of planes."""
    N = 1 << (2 * n)
    planes = set()
    for a in range(1, N):
        for b in range(a + 1, N):
            if symp(a, b, n):
                planes.add(frozenset({0, a, b, a ^ b}))
    subs = {frozenset({0}), frozenset(range(N))}
    subs |= planes
    if n == 3:
        subs |= {perp(W, n) for W in planes}
    if n > 3:
        raise NotImplementedError
    return sorted(subs, key=lambda W: (len(W), sorted(W)))


def swap_poly(W, n):
    """s_W(v) defined by (-1)^{s_W(v)} = 2^{-m} sum_{w in W} (-1)^{kappa(w)+[w,v]}  (dim W = 2m)."""
    size = len(W)
    m2 = size.bit_length() - 1
    assert m2 % 2 == 0
    root = 1 << (m2 // 2)
    t = 0
    for v in range(1 << (2 * n)):
        S = sum(-1 if (kappa(w, n) ^ symp(w, v, n)) else 1 for w in W)
        assert abs(S) == root, ("Fourier check failed", S, root)
        if S < 0:
            t |= 1 << v
    return t


def projection_onto(W, n):
    """pi_W along W^perp, as a function on labels (dict)."""
    Wp = perp(W, n)
    pi = {}
    for w in W:
        for u in Wp:
            pi[w ^ u] = w
    assert len(pi) == 1 << (2 * n)
    return pi


def arf_of_kappa_on(W, n):
    ones = sum(kappa(w, n) for w in W)
    return 1 if 2 * ones > len(W) else 0


def swap_poly_via_projection(W, n):
    pi = projection_onto(W, n)
    arf = arf_of_kappa_on(W, n)
    return tt_from_func(lambda v: kappa(pi[v], n) ^ arf, n)


def twisted_swap_polys(W, n):
    """CJ-frame family kappa(pi_W v) + [a, v] with a in W and kappa(a) = Arf(kappa|W)."""
    pi = projection_onto(W, n)
    arf = arf_of_kappa_on(W, n)
    out = []
    for a in sorted(W):
        if kappa(a, n) == arf:
            out.append(tt_from_func(lambda v, a=a: kappa(pi[v], n) ^ symp(a, v, n), n))
    return out


def purity_is_one(E, normsq, W, n):
    """2^{-m} sum_{w in W} <P_w>^2 == 1, exactly (E unnormalized expectations, normsq = psi^dag psi)."""
    m2 = len(W).bit_length() - 1
    root = 1 << (m2 // 2)
    s = ZERO
    for w in W:
        s = cadd(s, cmul(E[w], E[w]))
    return s == cscale(cmul(normsq, normsq), root)


# ----------------------------------------------------------------------------------------
# Gates for building states (exact, unnormalized Hadamard)
# ----------------------------------------------------------------------------------------
def apply_1q(psi, n, q, U):
    """U = ((a,b),(c,d)) acting on qubit q."""
    b = n - 1 - q
    out = list(psi)
    for j in range(1 << n):
        if not (j >> b) & 1:
            k = j | (1 << b)
            x0, x1 = psi[j], psi[k]
            out[j] = cadd(cmul(U[0][0], x0), cmul(U[0][1], x1))
            out[k] = cadd(cmul(U[1][0], x0), cmul(U[1][1], x1))
    return out


H_GATE = ((ONE, ONE), (ONE, cint(-1)))
S_GATE = ((ONE, ZERO), (ZERO, I_UNIT))


def apply_cnot(psi, n, c, t):
    bc, bt = n - 1 - c, n - 1 - t
    out = list(psi)
    for j in range(1 << n):
        if (j >> bc) & 1:
            out[j] = psi[j ^ (1 << bt)]
    return out


def apply_word(psi, n, word):
    for g in word:
        if g[0] == "H":
            psi = apply_1q(psi, n, g[1], H_GATE)
        elif g[0] == "S":
            psi = apply_1q(psi, n, g[1], S_GATE)
        elif g[0] == "CX":
            psi = apply_cnot(psi, n, g[1], g[2])
        else:
            raise ValueError(g)
    return psi


def random_word(rng, n, length):
    w = []
    for _ in range(length):
        r = rng.random()
        if n > 1 and r < 0.3:
            c, t = rng.sample(range(n), 2)
            w.append(("CX", c, t))
        elif r < 0.65:
            w.append(("H", rng.randrange(n)))
        else:
            w.append(("S", rng.randrange(n)))
    return w


def kron(a, b):
    return [cmul(x, y) for x in a for y in b]


def vec(*entries):
    """Build a state from ints / (re, im) pairs / field elements."""
    out = []
    for e in entries:
        if isinstance(e, int):
            out.append(cint(e))
        elif isinstance(e, tuple) and len(e) == 2:
            out.append(gauss(*e))
        else:
            out.append(e)
    return out


def vstr(psi):
    return "(" + ", ".join(cstr(a) for a in psi) + ")"
