#!/usr/bin/env python3
"""check_pure.py -- independent exact checks of the Dec 19 manuscript
"Complete Characterization of Quadratic Bell Constraints for All n-Qubit Pure States ..."
(paper-07-quadratic-bell-rigidity), pure states, under BOTH two-copy laws:

  ID  identical copies   b(v) = |<Phi_v|psi (x) psi>|^2        (Aguilar et al. Def., Haug Eq. B2)
  CJ  conjugated copy    b(v) = |<Phi_v|psi (x) conj psi>|^2   (manuscript main.tex line 26, literal)

Method (different from the manuscript's): exact supports over Z[zeta_24], the full F2 space K of
degree-<=2 Boolean polynomials vanishing on each support, and explicit generating families.
Nothing from the manuscript's script is imported or run.

Run:  python3 check_pure.py      (writes check_pure.log and check_pure.json next to this file)
"""
import json
import os
import random
import sys
import time
from itertools import combinations, product

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from bellcore import *  # noqa: E402,F401,F403

LOG = []


def log(*a):
    s = " ".join(str(x) for x in a)
    print(s, flush=True)
    LOG.append(s)


def script_name(v, n):
    """The manuscript script numbers qubits from the least significant index bit; reverse ours."""
    return pauli_name(v, n)[::-1]


# =========================================================================================
# per-n context
# =========================================================================================
class Ctx:
    def __init__(self, n):
        self.n = n
        self.N = 1 << (2 * n)
        self.d = 1 << n
        self.full = (1 << self.N) - 1
        self.monos, self.mono_names = rm2_monomials(n)
        self.aff = affine_tts(n)
        self.subs = [W for W in nondegenerate_subspaces(n) if len(W) > 1]
        self.sW = {W: swap_poly(W, n) for W in self.subs}
        self.tw = {W: twisted_swap_polys(W, n) for W in self.subs}
        self.kap = tt_from_func(lambda v: kappa(v, n), n)
        self.quadric = self.full & ~self.kap
        self.affs = [(u, c, tt_from_func(lambda v, u=u, c=c: symp(u, v, n) ^ c, n))
                     for u in range(self.N) for c in (0, 1)]
        self.I = identity(2 * n)


CTX = {}


def ctx(n):
    if n not in CTX:
        CTX[n] = Ctx(n)
    return CTX[n]


# =========================================================================================
# analysis of one pure state under one law
# =========================================================================================
def char_identity(n, law, amps, E):
    """sum_v |a(v)|^2 (-1)^[u,v] = d * s(u) * E[u]^2, s = (-1)^kappa(u) (ID) or +1 (CJ)."""
    d = 1 << n
    N = 1 << (2 * n)
    absq = [cmul(a, cconj(a)) for a in amps]
    for u in range(N):
        s = ZERO
        for v in range(N):
            if absq[v] != ZERO:
                s = csub(s, absq[v]) if symp(u, v, n) else cadd(s, absq[v])
        rhs = cscale(cmul(E[u], E[u]), d)
        if law == "ID" and kappa(u, n):
            rhs = cneg(rhs)
        if s != rhs:
            return False
    return True


def cj_criterion(E, nsq, W, a, n):
    """CJ exactness criterion for kappa(pi_W v)+[a,v]:  2^-m sum_{w in W} (-1)^{kappa(w)+[a,w]} <P_w>^2 = 1."""
    m2 = len(W).bit_length() - 1
    root = 1 << (m2 // 2)
    s = ZERO
    for w in W:
        t = cmul(E[w], E[w])
        s = csub(s, t) if (kappa(w, n) ^ symp(a, w, n)) else cadd(s, t)
    return s == cscale(cmul(nsq, nsq), root)


def analyze(psi, n, law, r_pred=None, do_char=True, enum_limit=12):
    C = ctx(n)
    amps = amplitudes(psi, n, law)
    supp = 0
    for v, a in enumerate(amps):
        if a != ZERO:
            supp |= 1 << v
    E = expectations(psi, n)
    nsq = norm2(psi)
    stabs = stabilizer_labels(psi, n)
    k = F2Span(stabs).rank
    K = kernel_on_support(supp, C.monos)
    dimK = len(K)
    Ksp = F2Span(K)
    res = {"law": law, "n": n, "supp": supp, "k": k, "dimK": dimK, "r_pred": r_pred}
    if do_char:
        res["char"] = char_identity(n, law, amps, E)
    # affine part <-> stabilizers
    aff_exact = {(u, c) for (u, c, t) in C.affs if t & supp == 0}
    aff_expect = {(0, 0)} | {(u, (kappa(u, n) if law == "ID" else 0)) for u in stabs}
    res["affine_ok"] = aff_exact == aff_expect
    # generating families
    e = {u: tt_from_func(lambda v, u=u: symp(u, v, n) ^ (kappa(u, n) if law == "ID" else 0), n)
         for u in stabs}
    E_lin = [e[u] for u in stabs]
    E_ideal = [e[u] & m for u in stabs for m in C.aff]
    if law == "ID":
        P = [C.sW[W] for W in C.subs if C.sW[W] & supp == 0]
    else:
        P = [t for W in C.subs for t in C.tw[W] if t & supp == 0]
    fam = E_ideal + P
    res["family_exact"] = all(Ksp.contains(f) for f in fam)
    res["gen_ideal"] = F2Span(E_ideal + P).rank == dimK
    res["gen_lin"] = F2Span(E_lin + P).rank == dimK
    res["gen_affine_lin_only"] = F2Span(E_lin).rank == dimK
    res["gen_affine_ideal_only"] = F2Span(E_ideal).rank == dimK
    res["n_P"] = len(P)
    # "core only" partial swaps: W inside the stabilizer orthogonal and meeting the stabilizer space
    # only in 0 (lifts of the residual phase space S^perp/S).  This isolates Haug's x1x2 point.
    if stabs:
        Sset = set(stabs) | {0}
        core_W = [W for W in C.subs if W.isdisjoint(Sset - {0}) and
                  all(symp(w, s, n) == 0 for w in W for s in stabs)]
        if law == "ID":
            Pc = [C.sW[W] for W in core_W if C.sW[W] & supp == 0]
        else:
            Pc = [t for W in core_W for t in C.tw[W] if t & supp == 0]
        res["gen_lin_core_only"] = F2Span(E_lin + Pc).rank == dimK
        res["gen_ideal_core_only"] = F2Span(E_ideal + Pc).rank == dimK
    if law == "ID" and r_pred is not None:
        res["dim_formula"] = dimK == k * (2 * n - k) + k * (k + 1) // 2 + r_pred
    # element-wise tests when K is small and the state is stabilizer-free
    if k == 0 and dimK <= enum_limit:
        els = span_elements(K)
        Ts = {}
        idem = True
        cval = True
        interp = True
        classes = {}
        for f in els:
            T = T_of(f, n)
            cl = classify_T(T, n)
            classes[cl] = classes.get(cl, 0) + 1
            Ts[f] = tuple(T)
            if not is_idem(T):
                idem = False
                continue
            if f == 0:
                continue
            W = frozenset(image_set(T, n))
            if W not in C.sW:
                interp = False
                continue
            if law == "ID":
                if tt_eval(f, 0) != arf_of_kappa_on(W, n):
                    cval = False
                if not (purity_is_one(E, nsq, W, n) and f == C.sW[W]):
                    interp = False
            else:
                # f must be a CJ-frame partial swap kappa(pi_W v)+[a,v] obeying the CJ criterion
                pi = projection_onto(W, n)
                ok = False
                for a in W:
                    g = tt_from_func(lambda v, a=a: kappa(pi[v], n) ^ symp(a, v, n), n)
                    if g == f:
                        ok = cj_criterion(E, nsq, W, a, n) and (kappa(a, n) == arf_of_kappa_on(W, n))
                        break
                if not ok:
                    interp = False
        res["core_idem"] = idem
        res["classes"] = classes
        res["interp"] = interp
        if law == "ID":
            res["c_equals_arf"] = cval
        Tl = [list(t) for t in set(Ts.values())]
        comm = all(matmul(A, B) == matmul(B, A) for A, B in combinations(Tl, 2))
        tset = set(Ts.values())
        closed = all(tuple(matmul(A, B)) in tset for A in Tl for B in Tl)
        res["boolean_commute"] = comm
        res["boolean_closed"] = closed
        res["has_identity"] = tuple(C.I) in tset
        # ID: r from unit-purity atoms (computed from Pauli expectations, not from the support)
        if law == "ID":
            U = [W for W in C.subs if purity_is_one(E, nsq, W, n)]
            atoms = [W for W in U if not any((W2 < W) for W2 in U)]
            res["r_purity_atoms"] = len(atoms)
            res["dimK_eq_atoms"] = dimK == len(atoms)
    res["c1"] = any(tt_eval(f, 0) for f in span_elements(K)) if dimK <= enum_limit else None
    res["origin_zero"] = amps[0] == ZERO
    return res


# =========================================================================================
# state families
# =========================================================================================
STAB1 = [vec(1, 0), vec(0, 1), vec(1, 1), vec(1, -1), vec(1, (0, 1)), vec(1, (0, -1))]
NONSTAB1 = [vec(1, 2), vec(2, (1, 1)), [ONE, ZETA8], [ONE, OMEGA], vec(1, (0, 2)),
            vec((1, 1), (2, -1)), vec(3, (1, 2)), vec((2, 1), (0, 1))]


def stabilizer_states_2q():
    out = []
    # singletons
    for j in range(4):
        out.append([ONE if i == j else ZERO for i in range(4)])
    # 2-point affine lines with relative phase i^k
    for a, b in combinations(range(4), 2):
        for kk in range(4):
            v = [ZERO] * 4
            v[a] = ONE
            v[b] = IPOW[kk]
            out.append(v)
    # full support: (-1)^Q(x) i^{l.x}
    for q1, q2, q12, l1, l2 in product((0, 1), repeat=5):
        v = []
        for j in range(4):
            x1, x2 = (j >> 1) & 1, j & 1
            Q = (q1 * x1 + q2 * x2 + q12 * x1 * x2) & 1
            ph = (l1 * x1 + l2 * x2) % 4
            e = IPOW[ph]
            v.append(cneg(e) if Q else e)
        out.append(v)
    return out


def rand_gauss_vec(rng, d, lo=-2, hi=2, real=False):
    while True:
        v = [gauss(rng.randint(lo, hi), 0 if real else rng.randint(lo, hi)) for _ in range(d)]
        if any(e != ZERO for e in v):
            return v


def build_families(n, rng):
    fam = []  # (family, name, psi, r_pred)
    if n == 1:
        vals = [gauss(a, b) for a in range(-2, 3) for b in range(-2, 3)]
        for a in vals:
            for b in vals:
                if a == ZERO and b == ZERO:
                    continue
                fam.append(("gauss_all", f"({cstr(a)},{cstr(b)})", [a, b], None))
        for i, s in enumerate(NONSTAB1):
            fam.append(("nonstab_pool", f"N{i}", s, 1))
        return fam
    if n == 2:
        for i, s in enumerate(stabilizer_states_2q()):
            fam.append(("stabilizer", f"stab{i}", s, 0))
        for i, a in enumerate(STAB1):
            for j, b in enumerate(NONSTAB1):
                fam.append(("prod_stab_nonstab", f"S{i}xN{j}", kron(a, b), 1))
                fam.append(("prod_stab_nonstab", f"N{j}xS{i}", kron(b, a), 1))
        for i, a in enumerate(NONSTAB1):
            for j, b in enumerate(NONSTAB1):
                fam.append(("prod_nonstab", f"N{i}xN{j}", kron(a, b), 2))
        for t in range(150):
            a, b = rng.choice(NONSTAB1), rng.choice(NONSTAB1)
            w = random_word(rng, 2, rng.randint(8, 20))
            fam.append(("clifford_hidden_product", f"C{t}(NxN)", apply_word(kron(a, b), 2, w), 2))
        for t in range(150):
            a, b = rng.choice(STAB1), rng.choice(NONSTAB1)
            w = random_word(rng, 2, rng.randint(8, 20))
            fam.append(("clifford_one_stabilizer", f"C{t}(SxN)", apply_word(kron(a, b), 2, w), 1))
        for t in range(300):
            fam.append(("generic_complex", f"G{t}", rand_gauss_vec(rng, 4), None))
        for t in range(100):
            fam.append(("generic_real", f"R{t}", rand_gauss_vec(rng, 4, real=True), None))
        fam.append(("special", "witness(1,2,2,3i)", vec(1, 2, 2, (0, 3)), 2))
        fam.append(("special", "chi(0,1,w,w^2)", [ZERO, ONE, OMEGA, cmul(OMEGA, OMEGA)], None))
        fam.append(("special", "(3,4,5i,0)", vec(3, 4, (0, 5), 0), None))
        fam.append(("special", "(1,1+i,1-i,i)", vec(1, (1, 1), (1, -1), (0, 1)), None))
        fam.append(("special", "TxT", kron([ONE, ZETA8], [ONE, ZETA8]), 2))
        return fam
    if n == 3:
        e0 = [ONE, ZERO]
        fam.append(("stabilizer", "|000>", kron(kron(e0, e0), e0), 0))
        fam.append(("stabilizer", "GHZ", vec(1, 0, 0, 0, 0, 0, 0, 1), 0))
        fam.append(("one_stabilizer", "W", vec(0, 1, 1, 0, 1, 0, 0, 0), None))
        for t in range(20):
            a, b, c = (rng.choice(NONSTAB1) for _ in range(3))
            fam.append(("prod3_nonstab", f"NNN{t}", kron(kron(a, b), c), 3))
        for t in range(40):
            a, b, c = (rng.choice(NONSTAB1) for _ in range(3))
            w = random_word(rng, 3, rng.randint(10, 24))
            fam.append(("clifford_prod3", f"C{t}(NNN)", apply_word(kron(kron(a, b), c), 3, w), 3))
        g2 = []
        while len(g2) < 40:
            v = rand_gauss_vec(rng, 4)
            r2 = analyze(v, 2, "ID", do_char=False)
            if r2["k"] == 0 and r2["dimK"] == 1:   # stabilizer-free and irreducible at n=2
                g2.append(v)
        for t in range(20):
            a = rng.choice(NONSTAB1)
            fam.append(("prod_1x2", f"Nx G2_{t}", kron(a, g2[t]), 2))
        for t in range(30):
            a = rng.choice(NONSTAB1)
            w = random_word(rng, 3, rng.randint(10, 24))
            fam.append(("clifford_1x2", f"C{t}(NxG2)", apply_word(kron(a, g2[20 + t % 20]), 3, w), 2))
        for t in range(40):
            fam.append(("generic_complex", f"G{t}", rand_gauss_vec(rng, 8), None))
        for t in range(20):
            w = random_word(rng, 3, rng.randint(10, 24))
            fam.append(("clifford_k1_r1", f"C{t}(0xG2)", apply_word(kron(e0, g2[t]), 3, w), 1))
        for t in range(20):
            a, b = rng.choice(NONSTAB1), rng.choice(NONSTAB1)
            w = random_word(rng, 3, rng.randint(10, 24))
            fam.append(("clifford_k1_r2", f"C{t}(0xNxN)", apply_word(kron(kron(e0, a), b), 3, w), 2))
        for t in range(15):
            a = rng.choice(NONSTAB1)
            w = random_word(rng, 3, rng.randint(10, 24))
            fam.append(("clifford_k2_r1", f"C{t}(00xN)", apply_word(kron(kron(e0, e0), a), 3, w), 1))
        for t in range(15):
            w = random_word(rng, 3, rng.randint(10, 24))
            fam.append(("clifford_stabilizer", f"C{t}|000>", apply_word(kron(kron(e0, e0), e0), 3, w), 0))
        tt = [ONE, ZETA8]
        fam.append(("T3", "TxTxT", kron(kron(tt, tt), tt), 3))
        for t in range(9):
            w = random_word(rng, 3, rng.randint(10, 24))
            fam.append(("T3", f"C{t}(TTT)", apply_word(kron(kron(tt, tt), tt), 3, w), 3))
        fam.append(("special", "witness x N0", kron(vec(1, 2, 2, (0, 3)), NONSTAB1[0]), 3))
        return fam
    raise ValueError(n)


def zero_origin_irreducible_n3(rng, tries=20000):
    """Search for stabilizer-free 3-qubit states with psi^T psi = 0 (origin outside the ID support)."""
    found = []
    sq = {1: ONE}
    sqrt2 = csub(POW[3], POW[9])     # zeta^3 - zeta^9 = sqrt2
    sqrt3 = csub(POW[2], POW[10])    # zeta^2 - zeta^10 = sqrt3
    assert cmul(sqrt2, sqrt2) == cint(2) and cmul(sqrt3, sqrt3) == cint(3)
    roots = {}
    for a in range(1, 7):
        roots[a * a] = cint(a)
        roots[2 * a * a] = cscale(sqrt2, a)
        roots[3 * a * a] = cscale(sqrt3, a)
        roots[6 * a * a] = cscale(cmul(sqrt2, sqrt3), a)
    for _ in range(tries):
        v = [gauss(rng.randint(-2, 2), rng.randint(-2, 2)) for _ in range(7)]
        s = bilinear(v, v)
        if s[1:] != (0,) * 7:
            continue
        m = s[0]
        if m <= 0 or m not in roots:
            continue
        psi = v + [cmul(I_UNIT, roots[m])]
        assert bilinear(psi, psi) == ZERO
        found.append(psi)
        if len(found) >= 12:
            break
    return found


# =========================================================================================
# Part A: the manuscript's witness under both laws and several coordinate readings
# =========================================================================================
def quad_tt(M_rows, c, n, reading):
    """Truth table (over our labels) of q^T M q + c, q the coordinate vector under a reading."""
    D = 2 * n

    def q_to_label(q):
        x = z = 0
        for i in range(n):
            if reading == "script_interleaved_lsb":      # verify_p9_two_way.py lines 113-118
                bx, bz = (q >> (2 * i)) & 1, (q >> (2 * i + 1)) & 1
                pos = i
            elif reading == "paper_interleaved_msb":     # Aguilar et al. q=(x1,z1,...,xn,zn), qubit 1 first
                bx, bz = (q >> (2 * i)) & 1, (q >> (2 * i + 1)) & 1
                pos = n - 1 - i
            elif reading == "block_x_then_z":            # q=(x1..xn, z1..zn)
                bx, bz = (q >> i) & 1, (q >> (n + i)) & 1
                pos = n - 1 - i
            else:
                raise ValueError(reading)
            x |= bx << pos
            z |= bz << pos
        return lab(x, z, n)

    t = 0
    for q in range(1 << D):
        val = c
        for i in range(D):
            if (q >> i) & 1:
                val ^= popcount(M_rows[i] & q) & 1
        if val:
            t |= 1 << q_to_label(q)
    return t


def gate_matrix(g, n):
    d = 1 << n
    cols = []
    for j in range(d):
        e = [ONE if i == j else ZERO for i in range(d)]
        cols.append(apply_word(e, n, [g]))
    return [[cols[c][r] for c in range(d)] for r in range(d)]


def mat_mul_c(A, B):
    d = len(A)
    return [[_dot([A[r][k] for k in range(d)], [B[k][c] for k in range(d)]) for c in range(d)] for r in range(d)]


def _dot(a, b):
    s = ZERO
    for x, y in zip(a, b):
        if x != ZERO and y != ZERO:
            s = cadd(s, cmul(x, y))
    return s


def transpose(A):
    return [list(r) for r in zip(*A)]


def conj_mat(A):
    return [[cconj(e) for e in r] for r in A]


def pauli_matrix(v, n):
    d = 1 << n
    cols = [pauli_apply(v, [ONE if i == j else ZERO for i in range(d)], n) for j in range(d)]
    return [[cols[c][r] for c in range(d)] for r in range(d)]


def bell_label_map(G, n, law):
    """v -> w with (G (x) G)|Phi_v> ~ |Phi_w> (ID) or (G (x) conj G)|Phi_v> ~ |Phi_w> (CJ).
    As matrices: Phi_v <-> P_v, and (A (x) B) acts as M -> A M B^T."""
    N = 1 << (2 * n)
    PM = [pauli_matrix(v, n) for v in range(N)]
    second = transpose(G) if law == "ID" else transpose(conj_mat(G))
    out = []
    for v in range(N):
        M = mat_mul_c(mat_mul_c(G, PM[v]), second)
        hits = []
        for w in range(N):
            tr = ZERO
            P = PM[w]
            for r in range(1 << n):
                for c in range(1 << n):
                    if P[c][r] != ZERO and M[r][c] != ZERO:
                        tr = cadd(tr, cmul(P[c][r], M[r][c]))
            if tr != ZERO:
                hits.append(w)
        assert len(hits) == 1, (v, hits)
        out.append(hits[0])
    return tuple(out)


def generators(n):
    gens = []
    for q in range(n):
        gens += [("H", q), ("S", q)]
    for c in range(n):
        for t in range(n):
            if c != t:
                gens.append(("CX", c, t))
    return gens


def clifford_group_label_maps(n, law):
    N = 1 << (2 * n)
    genmaps = {g: bell_label_map(gate_matrix(g, n), n, law) for g in generators(n)}
    ident = tuple(range(N))
    seen = {ident}
    frontier = [ident]
    while frontier:
        nxt = []
        for g in frontier:
            for h in genmaps.values():
                comp = tuple(h[g[v]] for v in range(N))
                if comp not in seen:
                    seen.add(comp)
                    nxt.append(comp)
        frontier = nxt
    return genmaps, seen


def find_product_frame(psi, maxlen=6):
    """Shortest gate word (H,S,CX on 2 qubits) making psi a product (det = 0)."""
    gens = generators(2)
    frontier = [([], psi)]
    for L in range(maxlen + 1):
        for w, s in frontier:
            det = csub(cmul(s[0], s[3]), cmul(s[1], s[2]))
            if det == ZERO:
                return w, s
        if L == maxlen:
            break
        frontier = [(w + [g], apply_word(s, 2, [g])) for (w, s) in frontier for g in gens]
    return None, None


def part_A():
    log("=" * 88)
    log("PART A  The manuscript's c = 1 witness psi = (1,2,2,3i)/sqrt18 under both laws")
    log("=" * 88)
    n = 2
    C = ctx(n)
    psi = vec(1, 2, 2, (0, 3))
    out = {}
    supp = {law: support_mask(psi, n, law) for law in ("ID", "CJ")}
    for law in ("ID", "CJ"):
        names = [pauli_name(v, n) for v in range(C.N) if (supp[law] >> v) & 1]
        log(f"  supp_{law} ({len(names)} labels, our names, qubit 0 first): {' '.join(names)}")
        out[f"supp_{law}"] = names
    log("  origin II in supp_ID:", bool(supp["ID"] & 1), "| origin II in supp_CJ:", bool(supp["CJ"] & 1))
    log("  psi^T psi =", cstr(bilinear(psi, psi)), " psi^dag psi =", cstr(norm2(psi)))
    E = expectations(psi, n)
    nsq = norm2(psi)
    mx = max((E[u] for u in range(1, C.N)), key=lambda e: abs(to_complex(e)))
    log("  max_{u != 0} |<P_u>| =", f"{abs(to_complex(mx))}/{to_complex(nsq).real}",
        "(exact check (12)^2 vs 18^2:", cmul(mx, mx) == cint(144), ")")
    log("  stabilizers:", stabilizer_labels(psi, n))
    M = [15, 14, 4, 8]
    rows = []
    for reading in ("script_interleaved_lsb", "paper_interleaved_msb", "block_x_then_z"):
        for c in (1, 0):
            f = quad_tt(M, c, n, reading)
            r = {"reading": reading, "c": c}
            for law in ("ID", "CJ"):
                viol = [pauli_name(v, n) for v in range(C.N) if (supp[law] >> v) & 1 and (f >> v) & 1]
                r[f"exact_{law}"] = not viol
                r[f"violations_{law}"] = viol
            rows.append(r)
            log(f"  M=[15,14,4,8], c={c}, reading={reading:24s} exact_ID={r['exact_ID']!s:5s} "
                f"exact_CJ={r['exact_CJ']!s:5s} CJ violations={r['violations_CJ']}")
    out["readings"] = rows
    f = quad_tt(M, 1, n, "script_interleaved_lsb")
    T = T_of(f, n)
    W = frozenset(image_set(T, n))
    log("  T = J B for the script reading: idempotent =", is_idem(T), "| class =", classify_T(T, n))
    log("  image(T), our names:", sorted(pauli_name(w, n) for w in W),
        "| script names:", sorted(script_name(w, n) for w in W))
    log("  unit purity on image(T):", purity_is_one(E, nsq, W, n),
        "| Arf(kappa|W) =", arf_of_kappa_on(W, n), "| f == s_W:", f == C.sW[W])
    out["T_idempotent"] = is_idem(T)
    out["image_script_names"] = sorted(script_name(w, n) for w in W)
    out["purity_one"] = purity_is_one(E, nsq, W, n)
    out["f_equals_sW"] = f == C.sW[W]
    # explicit Clifford frame
    w, s = find_product_frame(psi)
    log("  shortest gate word making psi a product:", w)
    if w is not None:
        genID = {g: bell_label_map(gate_matrix(g, n), n, "ID") for g in generators(n)}
        gmap = tuple(range(C.N))
        for g in w:
            h = genID[g]
            gmap = tuple(h[gmap[v]] for v in range(C.N))
        t = gmap[0]
        log("  C psi =", vstr(s), "| ID label map sends II to", pauli_name(t, n),
            "| kappa_A(t) for A={0},{1}:", kappa_A(t, n, [0]), kappa_A(t, n, [1]))
        for A in ([0], [1]):
            pull = tt_from_func(lambda v: kappa_A(gmap[v], n, A), n)
            log(f"    pull-back of kappa_{A} through the frame equals f_M: {pull == f}; exact on supp_ID: {pull & supp['ID'] == 0}")
        Es = expectations(s, n)
        ns = norm2(s)
        for q in (0, 1):
            bl = []
            for P1 in "XYZ":
                name = P1 + "I" if q == 0 else "I" + P1
                bl.append(f"{P1}:{cstr(Es[pauli_from_name(name)])}")
            log(f"    factor on qubit {q}: unnormalized Bloch components {bl}, norm^2 = {cstr(ns)}")
        out["frame_word"] = [list(g) for g in w]
    # n=2 c=1 planes
    planes_arf1 = [W for W in C.subs if len(W) == 4 and arf_of_kappa_on(W, n) == 1]
    log("  planes W with Arf(kappa|W)=1:", [sorted(pauli_name(x, n) for x in W) for W in planes_arf1])
    Q0 = C.quadric & ~1
    for W in planes_arf1:
        log(f"    s_W vanishes on quadric minus origin: {C.sW[W] & Q0 == 0}; s_W(0) = {tt_eval(C.sW[W], 0)}")
    out["arf1_planes"] = [sorted(pauli_name(x, n) for x in W) for W in planes_arf1]
    out["arf1_sW_vanish_on_quadric_minus_origin"] = all(C.sW[W] & Q0 == 0 for W in planes_arf1)
    return out


# =========================================================================================
# Part B: explicit Clifford cross-check of the partial-swap families (n = 1, 2)
# =========================================================================================
def part_B():
    log("=" * 88)
    log("PART B  Pull-backs of kappa_A through explicit Cliffords vs the symplectic formulas")
    log("=" * 88)
    out = {}
    for n in (1, 2):
        C = ctx(n)
        for law in ("ID", "CJ"):
            genmaps, group = clifford_group_label_maps(n, law)
            affine = True
            linear = True
            for g in group:
                t = g[0]
                Fv = [g[v] ^ t for v in range(C.N)]
                for u in range(C.N):
                    for v in range(C.N):
                        if Fv[u ^ v] != Fv[u] ^ Fv[v]:
                            affine = False
                        if symp(Fv[u], Fv[v], n) != symp(u, v, n):
                            affine = False
                if t != 0:
                    linear = False
            pulls = set()
            for g in group:
                for r in range(n + 1):
                    for A in combinations(range(n), r):
                        pulls.add(tt_from_func(lambda v: kappa_A(g[v], n, list(A)), n))
            if law == "ID":
                formula = {C.sW[W] for W in C.subs} | {0}
            else:
                formula = {t for W in C.subs for t in C.tw[W]} | {0}
            ok = pulls == formula
            tr = {gname: pauli_name(m[0], n) for gname, m in ((str(g), m) for g, m in genmaps.items())}
            log(f"  n={n} {law}: group of label maps has {len(group)} elements; affine-symplectic: {affine}; "
                f"all linear (no shift): {linear}; distinct pull-backs {len(pulls)}; equal to formula family: {ok}")
            log(f"     generator shifts (image of II): {tr}")
            out[f"n{n}_{law}"] = {"group": len(group), "affine_symplectic": affine, "linear": linear,
                                  "pullbacks": len(pulls), "equal_formula": ok}
    return out


# =========================================================================================
# Part C: census of alternating polar forms at n = 2 (manuscript Lean lines 497-526)
# =========================================================================================
def part_C():
    log("=" * 88)
    log("PART C  Census of the 64 alternating polar forms at n = 2")
    log("=" * 88)
    n = 2
    D = 4
    J = J_matrix(n)
    counts = {}
    for bits in range(64):
        B = [0] * D
        idx = 0
        for i in range(D):
            for j in range(i + 1, D):
                if (bits >> idx) & 1:
                    B[i] |= 1 << j
                    B[j] |= 1 << i
                idx += 1
        cl = classify_T(matmul(J, B), n)
        counts[cl] = counts.get(cl, 0) + 1
    log("  classes:", counts, "(manuscript Lean: 1 zero + 1 global + 20 projections + 15 nilpotent + 15 shifted + 12 irreducible)")
    return counts


# =========================================================================================
# Part D: families, both laws
# =========================================================================================
TESTS = ["char", "affine_ok", "family_exact", "gen_ideal", "gen_lin", "dim_formula", "core_idem",
         "interp", "c_equals_arf", "boolean_commute", "boolean_closed", "dimK_eq_atoms", "gen_ideal_core_only"]
# reported but NOT expected to pass for states with stabilizers (Haug's x1x2 remark):
DIAG = ["gen_lin_core_only"]


def part_D(rng):
    log("=" * 88)
    log("PART D  State families, n = 1, 2, 3, both laws")
    log("=" * 88)
    summary = {}
    lattice = {}
    c1_rows = []
    counterexamples = []
    for n in (1, 2, 3):
        t0 = time.time()
        fam = build_families(n, rng)
        if n == 3:
            for i, z in enumerate(zero_origin_irreducible_n3(rng)):
                fam.append(("zero_origin_n3", f"Z{i}", z, None))
        for law in ("ID", "CJ"):
            agg = {}
            diag = {}
            per_family = {}
            for (family, name, psi, r_pred) in fam:
                res = analyze(psi, n, law, r_pred=r_pred, do_char=(n < 3 or name.endswith("0")))
                if family in ("special", "zero_origin_n3") or name in ("W", "GHZ"):
                    log(f"    [{law} n={n}] {name}: k={res['k']} dimK={res['dimK']} c1={res['c1']} "
                        f"classes={res.get('classes')} gen_lin={res['gen_lin']} origin_zero={res['origin_zero']}")
                for tname in DIAG:
                    if tname in res:
                        a = diag.setdefault(tname, [0, 0])
                        a[0] += 1
                        a[1] += 1 if res[tname] else 0
                for tname in TESTS:
                    if tname in res:
                        a = agg.setdefault(tname, [0, 0])
                        a[0] += 1
                        if res[tname]:
                            a[1] += 1
                        else:
                            counterexamples.append({"n": n, "law": law, "family": family, "state": name,
                                                    "test": tname, "psi": vstr(psi)})
                pf = per_family.setdefault(family, {"count": 0, "k": {}, "dimK": {}, "gen_affine_lin_only_fail": 0,
                                                    "gen_lin": 0, "gen_ideal": 0})
                pf["count"] += 1
                pf["k"][res["k"]] = pf["k"].get(res["k"], 0) + 1
                pf["dimK"][res["dimK"]] = pf["dimK"].get(res["dimK"], 0) + 1
                pf["gen_affine_lin_only_fail"] += 0 if res["gen_affine_lin_only"] else 1
                pf["gen_lin"] += 1 if res["gen_lin"] else 0
                pf["gen_ideal"] += 1 if res["gen_ideal"] else 0
                if n == 2 and law == "ID":
                    s = res["supp"]
                    ent = lattice.setdefault(s, {"k": set(), "dimK": set(), "families": set(), "c1": set(), "names": []})
                    ent["k"].add(res["k"])
                    ent["dimK"].add(res["dimK"])
                    ent["families"].add(family)
                    ent["c1"].add(res["c1"])
                    if len(ent["names"]) < 3:
                        ent["names"].append(name)
                if law == "ID" and res["k"] == 0 and n in (2, 3):
                    c1_rows.append({"n": n, "family": family, "state": name, "c1": res["c1"],
                                    "origin_zero": res["origin_zero"], "dimK": res["dimK"]})
            summary[f"n{n}_{law}"] = {"states": len(fam), "tests": agg, "diagnostic": diag, "families": per_family}
            log(f"  n={n} law={law}: {len(fam)} states  ({time.time() - t0:.1f}s)")
            for tname in TESTS:
                if tname in agg:
                    log(f"      {tname:20s} passed {agg[tname][1]}/{agg[tname][0]}")
            for tname in DIAG:
                if tname in diag:
                    log(f"      {tname:20s} (diagnostic, states with stabilizers) holds {diag[tname][1]}/{diag[tname][0]}")
            for family, pf in per_family.items():
                log(f"      [{family}] n={pf['count']} k-dist={dict(sorted(pf['k'].items()))} "
                    f"dimK-dist={dict(sorted(pf['dimK'].items()))} gen_lin={pf['gen_lin']} gen_ideal={pf['gen_ideal']} "
                    f"'affine-span-only' fails={pf['gen_affine_lin_only_fail']}")
    # real states: ID support == CJ support
    real_ok = True
    for t in range(200):
        v = rand_gauss_vec(rng, 4, real=True)
        if support_mask(v, 2, "ID") != support_mask(v, 2, "CJ"):
            real_ok = False
    log(f"  control: for 200 real 2-qubit states the ID and CJ supports coincide: {real_ok}")
    # c = 1 vs origin zero
    for n in (2, 3):
        rows = [r for r in c1_rows if r["n"] == n]
        both = sum(1 for r in rows if r["c1"] and r["origin_zero"])
        oz_only = [r for r in rows if r["origin_zero"] and not r["c1"]]
        c1_only = [r for r in rows if r["c1"] and not r["origin_zero"]]
        log(f"  c=1 analysis n={n} (ID, stabilizer-free): {len(rows)} states; c=1 and origin-zero: {both}; "
            f"origin-zero without c=1: {len(oz_only)}; c=1 without origin-zero: {len(c1_only)}")
        for r in oz_only[:5]:
            log(f"      origin-zero but no c=1 constraint: {r['family']} {r['state']} dimK={r['dimK']}")
    lat = []
    for s, ent in lattice.items():
        lat.append({"supp": s, "size": popcount(s), "labels": [pauli_name(v, 2) for v in range(16) if (s >> v) & 1],
                    "k": sorted(ent["k"]), "dimK": sorted(ent["dimK"]), "families": sorted(ent["families"]),
                    "c1": sorted(x for x in ent["c1"] if x is not None), "examples": ent["names"]})
    lat.sort(key=lambda e: (e["size"], e["supp"]))
    log(f"  distinct ID supports realized at n=2: {len(lat)}")
    for e in lat:
        log(f"      size {e['size']:2d} k={e['k']} dimK={e['dimK']} c1={e['c1']} families={e['families']} labels={' '.join(e['labels'])}")
    return summary, lat, c1_rows, counterexamples, real_ok


# =========================================================================================
# Part E: adversarial controls
# =========================================================================================
def part_E(lattice):
    log("=" * 88)
    log("PART E  Adversarial controls: fake supports and mutations")
    log("=" * 88)
    n = 2
    C = ctx(n)
    realized = {e["supp"] for e in lattice}
    stats = {"subsets": 0, "no_affine": 0, "no_affine_nonidem": 0, "realized_no_affine_nonidem": 0}
    example = None
    for S in range(1, 1 << 16):
        stats["subsets"] += 1
        if any(t & S == 0 for (u, c, t) in C.affs if not (u == 0 and c == 0)):
            continue
        stats["no_affine"] += 1
        K = kernel_on_support(S, C.monos)
        if len(K) > 10:
            continue
        bad = any(not is_idem(T_of(f, n)) for f in span_elements(K))
        if bad:
            stats["no_affine_nonidem"] += 1
            if S in realized:
                stats["realized_no_affine_nonidem"] += 1
            if example is None:
                example = S
    log(f"  all nonempty subsets of F2^4 as fake supports: {stats['subsets']}")
    log(f"  ... with no exact affine function (look stabilizer-free): {stats['no_affine']}")
    log(f"  ... of which have an exact quadratic with NON-idempotent T: {stats['no_affine_nonidem']}")
    log(f"  ... and of those, realized by some pure state in Part D (must be 0): {stats['realized_no_affine_nonidem']}")
    if example is not None:
        K = kernel_on_support(example, C.monos)
        f = next(f for f in span_elements(K) if not is_idem(T_of(f, n)))
        log(f"  example fake support: {[pauli_name(v, n) for v in range(16) if (example >> v) & 1]}; "
            f"offending T class: {classify_T(T_of(f, n), n)}")
    # mutation: delete one point from realized stabilizer-free supports
    mut = {"tried": 0, "nonidem": 0}
    for e in lattice:
        if e["k"] != [0]:
            continue
        S = e["supp"]
        for v in range(16):
            if (S >> v) & 1:
                S2 = S & ~(1 << v)
                if any(t & S2 == 0 for (u, c, t) in C.affs if not (u == 0 and c == 0)):
                    continue
                mut["tried"] += 1
                K = kernel_on_support(S2, C.monos)
                if any(not is_idem(T_of(f, n)) for f in span_elements(K)):
                    mut["nonidem"] += 1
    log(f"  mutation control: delete one label from a realized stabilizer-free support (and keep it affine-free): "
        f"{mut['tried']} mutants, {mut['nonidem']} acquire a non-idempotent exact quadratic")
    stats["mutation"] = mut
    stats["example"] = [pauli_name(v, n) for v in range(16) if example is not None and (example >> v) & 1]
    return stats


def analyze_n4(psi, law, r_pred=None):
    """n = 4 without subspace enumeration: the partial-swap family is taken to be every exact f
    whose T_f is idempotent (frame-free form of 'subsystem-purity constraint', main.tex line 32)."""
    n = 4
    monos, _ = rm2_monomials(n)
    aff = monos[: 1 + 2 * n]
    amps = amplitudes(psi, n, law)
    supp = 0
    for v, a in enumerate(amps):
        if a != ZERO:
            supp |= 1 << v
    stabs = stabilizer_labels(psi, n)
    k = F2Span(stabs).rank
    K = kernel_on_support(supp, monos)
    dimK = len(K)
    res = {"k": k, "dimK": dimK, "r_obs": dimK - (k * (2 * n - k) + k * (k + 1) // 2)}
    N = 1 << (2 * n)
    affs_exact = set()
    for u in range(N):
        for c in (0, 1):
            t = tt_from_func(lambda v, u=u, c=c: symp(u, v, n) ^ c, n)
            if t & supp == 0:
                affs_exact.add((u, c))
    res["affine_ok"] = affs_exact == ({(0, 0)} | {(u, (kappa(u, n) if law == "ID" else 0)) for u in stabs})
    e = {u: tt_from_func(lambda v, u=u: symp(u, v, n) ^ (kappa(u, n) if law == "ID" else 0), n) for u in stabs}
    E_lin = [e[u] for u in stabs]
    E_ideal = [e[u] & m for u in stabs for m in aff]
    els = span_elements(K)
    Pall = []
    nonidem = 0
    for f in els:
        T = T_of(f, n)
        if is_idem(T):
            if f:
                Pall.append(f)
        else:
            nonidem += 1
    res["gen_lin"] = F2Span(E_lin + Pall).rank == dimK
    res["gen_ideal"] = F2Span(E_ideal + Pall).rank == dimK
    res["nonidem_elements"] = nonidem
    if k == 0:
        res["core_idem"] = nonidem == 0
        Ts = {tuple(T_of(f, n)) for f in els}
        Tl = [list(t) for t in Ts]
        res["boolean_closed"] = all(tuple(matmul(A, B)) in Ts for A in Tl for B in Tl)
        res["has_identity"] = tuple(identity(2 * n)) in Ts
    if r_pred is not None and law == "ID":
        res["dim_formula"] = res["r_obs"] == r_pred
    return res


def part_F(rng):
    log("=" * 88)
    log("PART F  n = 4 samples (Higuchi-Sudbery M4 named in the manuscript script docstring, line 18)")
    log("=" * 88)
    n = 4
    w2 = cmul(OMEGA, OMEGA)
    M4 = [ZERO] * 16
    for s, amp in (("0011", ONE), ("1100", ONE), ("1010", OMEGA), ("0101", OMEGA), ("1001", w2), ("0110", w2)):
        M4[int(s, 2)] = amp
    tt = [ONE, ZETA8]
    e0 = [ONE, ZERO]
    g2 = []
    while len(g2) < 6:
        v = rand_gauss_vec(rng, 4)
        r2 = analyze(v, 2, "ID", do_char=False)
        if r2["k"] == 0 and r2["dimK"] == 1:
            g2.append(v)
    cases = [("M4 Higuchi-Sudbery", M4, None),
             ("TxTxTxT", kron(kron(tt, tt), kron(tt, tt)), 4)]
    for t in range(3):
        cases.append((f"C{t}(TTTT)", apply_word(kron(kron(tt, tt), kron(tt, tt)), 4, random_word(rng, 4, 24)), 4))
    for t in range(3):
        cases.append((f"C{t}(G2xG2)", apply_word(kron(g2[t], g2[t + 3]), 4, random_word(rng, 4, 24)), 2))
    for t in range(2):
        cases.append((f"C{t}(0xG2xN)", apply_word(kron(kron(e0, g2[t]), NONSTAB1[t]), 4, random_word(rng, 4, 24)), 2))
    for t in range(2):
        cases.append((f"C{t}(00xG2)", apply_word(kron(kron(e0, e0), g2[t]), 4, random_word(rng, 4, 24)), 1))
    for t in range(2):
        cases.append((f"G{t} generic", rand_gauss_vec(rng, 16), None))
    out = []
    for law in ("ID", "CJ"):
        for name, psi, r_pred in cases:
            t0 = time.time()
            r = analyze_n4(psi, law, r_pred)
            r["name"], r["law"] = name, law
            out.append(r)
            log(f"  {law} {name:22s} k={r['k']} dimK={r['dimK']} r_obs={r['r_obs']} affine_ok={r['affine_ok']} "
                f"gen_lin={r['gen_lin']} gen_ideal={r['gen_ideal']} core_idem={r.get('core_idem')} "
                f"closed={r.get('boolean_closed')} identity={r.get('has_identity')} dim_formula={r.get('dim_formula')} "
                f"({time.time() - t0:.1f}s)")
    return out


def main():
    t0 = time.time()
    rng = random.Random(20270101)
    log("check_pure.py  exact checks, pure states  (seed 20270101)")
    A = part_A()
    B = part_B()
    Cc = part_C()
    D, lattice, c1_rows, cex, real_ok = part_D(rng)
    E = part_E(lattice)
    F = part_F(random.Random(4444))
    for r in F:
        for tname in ("affine_ok", "gen_lin", "gen_ideal", "core_idem", "boolean_closed", "dim_formula"):
            if tname in r and r[tname] is False:
                cex.append({"n": 4, "law": r["law"], "state": r["name"], "test": tname})
    log("=" * 88)
    log(f"COUNTEREXAMPLES to any test: {len(cex)}")
    for c in cex[:40]:
        log("   ", c)
    log(f"total time {time.time() - t0:.1f}s")
    with open(os.path.join(HERE, "check_pure.json"), "w") as fh:
        json.dump({"partA_witness": A, "partB_clifford": B, "partC_census": Cc, "partD_summary": D,
                   "lattice_n2_ID": lattice, "counterexamples": cex, "real_states_ID_eq_CJ": real_ok,
                   "partE_adversarial": E, "partF_n4": F, "c1_rows": c1_rows}, fh, indent=1, default=str)
    with open(os.path.join(HERE, "check_pure.log"), "w") as fh:
        fh.write("\n".join(LOG) + "\n")


if __name__ == "__main__":
    main()
