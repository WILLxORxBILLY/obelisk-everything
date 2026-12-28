#!/usr/bin/env python3
"""
Standalone, zero-dependency verification of residual Pauli operators and full signed
two-qubit Clifford synthesis in the [[20, 2, 6]] C4-Helix code (arXiv:2609.03194).

Requires only the Python 3 standard library. Verifies every claim two independent ways:
  1. Exact 20-qubit signed-Pauli stabilizer normalizer conjugation (i^p X^x Z^z modulo
     the 2^18-element +1 stabilizer group from Table I, Fig. 4, and Fig. 5c).
  2. Independent exact 4x4 symbolic unitary matrix BFS over Z[zeta_8, 1/2] in U(4)/U(1).
"""

from collections import deque
import heapq

N_PHYS = 20

# Table I (right panel) of arXiv:2609.03194: self-dual CSS stabilizer supports (H_X = H_Z)
STABILIZER_SUPPORTS = [
    [0, 1, 2, 3],
    [4, 5, 6, 7],
    [8, 9, 10, 11],
    [12, 13, 14, 15],
    [16, 17, 18, 19],
    [0, 3, 6, 7, 10, 11, 12, 15],
    [4, 7, 8, 9, 14, 15, 16, 19],
    [1, 2, 8, 11, 12, 13, 18, 19],
    [2, 3, 5, 6, 13, 14, 16, 17],
    [0, 1, 4, 5, 9, 10, 17, 18],
]

LOGICAL_X0 = [2, 3, 8, 11, 12, 15]
LOGICAL_X1 = [0, 3, 6, 7, 18, 19]
LOGICAL_Z0 = [0, 3, 6, 7, 18, 19]
LOGICAL_Z1 = [2, 3, 8, 11, 12, 15]


def mask_of(qubits):
    m = 0
    for q in qubits:
        m |= (1 << q)
    return m


def parity(m):
    return bin(m).count("1") & 1


# ==============================================================================
# Method 1: Exact 20-qubit signed Pauli normalizer algebra W(x, z, p) = i^p X^x Z^z
# ==============================================================================

def pauli_mul(w1, w2):
    x1, z1, p1 = w1
    x2, z2, p2 = w2
    return (x1 ^ x2, z1 ^ z2, (p1 + p2 + 2 * parity(z1 & x2)) & 3)


def pauli_inv(w):
    x, z, p = w
    return (x, z, (-p - 2 * parity(z & x)) & 3)


class PhysicalClifford20:
    def __init__(self, x_img, z_img):
        self.x_img = list(x_img)
        self.z_img = list(z_img)

    @staticmethod
    def identity():
        return PhysicalClifford20(
            [(1 << q, 0, 0) for q in range(N_PHYS)],
            [(0, 1 << q, 0) for q in range(N_PHYS)],
        )

    def conjugate(self, w):
        x, z, p = w
        acc = (0, 0, p)
        for q in range(N_PHYS):
            if (x >> q) & 1:
                acc = pauli_mul(acc, self.x_img[q])
        for q in range(N_PHYS):
            if (z >> q) & 1:
                acc = pauli_mul(acc, self.z_img[q])
        return acc

    def then(self, nxt):
        return PhysicalClifford20(
            [nxt.conjugate(w) for w in self.x_img],
            [nxt.conjugate(w) for w in self.z_img],
        )


def phys_swap(a, b):
    g = PhysicalClifford20.identity()
    g.x_img[a], g.x_img[b] = g.x_img[b], g.x_img[a]
    g.z_img[a], g.z_img[b] = g.z_img[b], g.z_img[a]
    return g


def phys_h(a):
    g = PhysicalClifford20.identity()
    g.x_img[a], g.z_img[a] = g.z_img[a], g.x_img[a]
    return g


def phys_s(a):
    g = PhysicalClifford20.identity()
    g.x_img[a] = (1 << a, 1 << a, 1)
    return g


def phys_sdg(a):
    g = PhysicalClifford20.identity()
    g.x_img[a] = (1 << a, 1 << a, 3)
    return g


def phys_cz(a, b):
    g = PhysicalClifford20.identity()
    g.x_img[a] = (1 << a, 1 << b, 0)
    g.x_img[b] = (1 << b, 1 << a, 0)
    return g


def build_c4_helix_code_and_gadgets():
    row_masks = [mask_of(s) for s in STABILIZER_SUPPORTS]
    basis = []
    for m in row_masks:
        cur = m
        for b in basis:
            if cur & (b & -b):
                cur ^= b
        if cur:
            basis.append(cur)
    assert len(basis) == 9

    for m1 in row_masks:
        for m2 in row_masks:
            assert parity(m1 & m2) == 0

    code_masks = set()
    for bits in range(1 << 9):
        acc = 0
        for idx, b in enumerate(basis):
            if (bits >> idx) & 1:
                acc ^= b
        code_masks.add(acc)
    assert len(code_masks) == 512

    X0 = (mask_of(LOGICAL_X0), 0, 0)
    X1 = (mask_of(LOGICAL_X1), 0, 0)
    Z0 = (0, mask_of(LOGICAL_Z0), 0)
    Z1 = (0, mask_of(LOGICAL_Z1), 0)

    # Verify code distance d = 6
    min_wt = min(
        bin(((X0[0] if a else 0) ^ (X1[0] if b else 0)) ^ m).count("1")
        for a in range(2) for b in range(2) if (a or b)
        for m in code_masks
    )
    assert min_wt == 6

    # 1. Fig. 4 Row 1: SWAP_{0,1}
    g_swap = PhysicalClifford20.identity()
    for i in range(5):
        g_swap = g_swap.then(phys_swap(4 * i, 2 + 4 * i))
    for i in range(4):
        g_swap = g_swap.then(phys_swap(i, i + 4))
    for i in range(4):
        g_swap = g_swap.then(phys_swap(i + 12, i + 16))
    for i in range(4):
        g_swap = g_swap.then(phys_swap(i + 4, i + 12))

    # 2. Fig. 4 Row 2: CNOT/SWAP automorphism
    g_cxswap = PhysicalClifford20.identity()
    for i in range(5):
        g_cxswap = g_cxswap.then(phys_swap(4 * i, 2 + 4 * i))
    for i in range(5):
        g_cxswap = g_cxswap.then(phys_swap(4 * i, 3 + 4 * i))

    # 3. Fig. 4 Row 3: Transversal H^{\otimes 20}
    g_hswap = PhysicalClifford20.identity()
    for i in range(20):
        g_hswap = g_hswap.then(phys_h(i))

    # 4a. Fig. 4 Row 4 literal i=0..3 truncation (missing fifth C4 block)
    g_cz_typo3 = PhysicalClifford20.identity()
    for i in range(4):
        g_cz_typo3 = g_cz_typo3.then(phys_sdg(4 * i)).then(phys_sdg(3 + 4 * i))
        g_cz_typo3 = g_cz_typo3.then(phys_s(1 + 4 * i)).then(phys_s(2 + 4 * i))
    typo_chk = g_cz_typo3.conjugate((row_masks[6], 0, 0))
    assert not (typo_chk[0] in code_masks and typo_chk[1] in code_masks and typo_chk[2] == 0)

    # 4b. Fig. 4 Row 4 across all 5 C4 blocks (i = 0..4)
    g_cz = PhysicalClifford20.identity()
    for i in range(5):
        g_cz = g_cz.then(phys_sdg(4 * i)).then(phys_sdg(3 + 4 * i))
        g_cz = g_cz.then(phys_s(1 + 4 * i)).then(phys_s(2 + 4 * i))

    # 5. Fig. 5c: Fold-transversal global phase gate
    g_ss = PhysicalClifford20.identity()
    g_ss = g_ss.then(phys_cz(0, 1)).then(phys_s(2)).then(phys_s(3))
    g_ss = g_ss.then(phys_cz(4, 5)).then(phys_s(6)).then(phys_s(7))
    g_ss = g_ss.then(phys_cz(8, 19)).then(phys_cz(9, 17)).then(phys_cz(10, 18)).then(phys_cz(11, 16))
    g_ss = g_ss.then(phys_cz(12, 14)).then(phys_s(13)).then(phys_s(15))

    # Hardware-debiased depth-1 CZ and global phase gates
    g_cz_clean = PhysicalClifford20.identity()
    for i in range(5):
        g_cz_clean = g_cz_clean.then(phys_sdg(4 * i)).then(phys_sdg(2 + 4 * i))
        g_cz_clean = g_cz_clean.then(phys_s(1 + 4 * i)).then(phys_s(3 + 4 * i))

    g_ss_clean = PhysicalClifford20.identity()
    g_ss_clean = g_ss_clean.then(phys_cz(0, 1)).then(phys_sdg(2)).then(phys_sdg(3))
    g_ss_clean = g_ss_clean.then(phys_cz(4, 5)).then(phys_sdg(6)).then(phys_sdg(7))
    g_ss_clean = g_ss_clean.then(phys_cz(8, 19)).then(phys_cz(9, 17)).then(phys_cz(10, 18)).then(phys_cz(11, 16))
    g_ss_clean = g_ss_clean.then(phys_cz(12, 14)).then(phys_sdg(13)).then(phys_sdg(15))

    gadgets = {
        "SWAP": g_swap,
        "CXSWAP": g_cxswap,
        "HSWAP": g_hswap,
        "CZ_Z1": g_cz,
        "SS_Z0Z1": g_ss,
        "CZ_clean": g_cz_clean,
        "SS_clean": g_ss_clean,
    }

    for name, gate in gadgets.items():
        for m in row_masks:
            ix = gate.conjugate((m, 0, 0))
            iz = gate.conjugate((0, m, 0))
            assert ix[0] in code_masks and ix[1] in code_masks and ix[2] == 0, name
            assert iz[0] in code_masks and iz[1] in code_masks and iz[2] == 0, name

    def decode_logical(w):
        for lx0 in range(2):
            for lx1 in range(2):
                for lz0 in range(2):
                    for lz1 in range(2):
                        rep = (0, 0, 0)
                        if lx0:
                            rep = pauli_mul(rep, X0)
                        if lx1:
                            rep = pauli_mul(rep, X1)
                        if lz0:
                            rep = pauli_mul(rep, Z0)
                        if lz1:
                            rep = pauli_mul(rep, Z1)
                        diff = pauli_mul(w, pauli_inv(rep))
                        if diff[0] in code_masks and diff[1] in code_masks:
                            return (lx0, lx1, lz0, lz1, diff[2])
        raise AssertionError("Not in normalizer")

    return {
        name: tuple(decode_logical(gate.conjugate(L)) for L in (X0, X1, Z0, Z1))
        for name, gate in gadgets.items()
    }


def mul_2q(u, v):
    dot = (u[2] & v[0]) ^ (u[3] & v[1])
    return (u[0] ^ v[0], u[1] ^ v[1], u[2] ^ v[2], u[3] ^ v[3], (u[4] + v[4] + 2 * dot) & 3)


def compose_2q(c_first, c_second):
    out = []
    for w in c_first:
        acc = (0, 0, 0, 0, w[4])
        for bit, img in zip(w[:4], c_second):
            if bit:
                acc = mul_2q(acc, img)
        out.append(acc)
    return tuple(out)


def symp_2q(c):
    return tuple(w[:4] for w in c)


def pauli_2q(px0, px1, pz0, pz1):
    ID2 = ((1, 0, 0, 0, 0), (0, 1, 0, 0, 0), (0, 0, 1, 0, 0), (0, 0, 0, 1, 0))
    return tuple(
        (g[0], g[1], g[2], g[3], 2 if ((pz0 & g[0]) ^ (pz1 & g[1]) ^ (px0 & g[2]) ^ (px1 & g[3])) else 0)
        for g in ID2
    )


def fmt_2q(w):
    p = w[4]
    chars = []
    for xj, zj in ((w[0], w[2]), (w[1], w[3])):
        if (xj, zj) == (0, 0):
            chars.append("I")
        elif (xj, zj) == (1, 0):
            chars.append("X")
        elif (xj, zj) == (0, 1):
            chars.append("Z")
        else:
            chars.append("Y")
            p = (p + 3) & 3
    return {0: "+", 1: "+i", 2: "-", 3: "-i"}[p] + "".join(chars)


# ==============================================================================
# Method 2: Independent exact 4x4 symbolic unitary BFS over Z[zeta_8, 1/2] / U(1)
# ==============================================================================

def c8_red(a0, a1, a2, a3, k):
    while k > 0 and ((a0 | a1 | a2 | a3) & 1) == 0:
        a0, a1, a2, a3, k = a0 >> 1, a1 >> 1, a2 >> 1, a3 >> 1, k - 1
    return (a0, a1, a2, a3, k)


C0 = (0, 0, 0, 0, 0)
C1 = (1, 0, 0, 0, 0)
CM1 = (-1, 0, 0, 0, 0)
CI = (0, 0, 1, 0, 0)
CZETA = (0, 1, 0, 0, 0)
CINV_S2 = (0, 1, 0, -1, 1)


def c8_add(x, y):
    a0, a1, a2, a3, kx = x
    b0, b1, b2, b3, ky = y
    if kx < ky:
        s = ky - kx
        return c8_red((a0 << s) + b0, (a1 << s) + b1, (a2 << s) + b2, (a3 << s) + b3, ky)
    if ky < kx:
        s = kx - ky
        return c8_red(a0 + (b0 << s), a1 + (b1 << s), a2 + (b2 << s), a3 + (b3 << s), kx)
    return c8_red(a0 + b0, a1 + b1, a2 + b2, a3 + b3, kx)


def c8_mul(x, y):
    a0, a1, a2, a3, kx = x
    b0, b1, b2, b3, ky = y
    return c8_red(
        a0 * b0 - a1 * b3 - a2 * b2 - a3 * b1,
        a0 * b1 + a1 * b0 - a2 * b3 - a3 * b2,
        a0 * b2 + a1 * b1 + a2 * b0 - a3 * b3,
        a0 * b3 + a1 * b2 + a2 * b1 + a3 * b0,
        kx + ky,
    )


def mat4_mul(A, B):
    return tuple(
        tuple(
            c8_add(
                c8_add(c8_mul(A[r][0], B[0][c]), c8_mul(A[r][1], B[1][c])),
                c8_add(c8_mul(A[r][2], B[2][c]), c8_mul(A[r][3], B[3][c])),
            )
            for c in range(4)
        )
        for r in range(4)
    )


def mat4_canon(A):
    first = next(A[r][c] for r in range(4) for c in range(4) if A[r][c][:4] != (0, 0, 0, 0))
    zp = C1
    for _ in range(8):
        t0, t1, t2, t3, _ = c8_mul(zp, first)
        if t2 == 0 and t1 == -t3:
            pos = (
                (t0 > 0 and t1 >= 0)
                or (t0 >= 0 and t1 > 0)
                or (t0 > 0 and t1 < 0 and t0 * t0 > 2 * t1 * t1)
                or (t0 < 0 and t1 > 0 and 2 * t1 * t1 > t0 * t0)
            )
            if pos:
                return tuple(tuple(c8_mul(zp, A[r][c]) for c in range(4)) for r in range(4))
        zp = c8_mul(zp, CZETA)
    raise AssertionError("Failed U(1) canonicalization")


def kron2(M, N):
    return tuple(
        tuple(c8_mul(M[r >> 1][c >> 1], N[r & 1][c & 1]) for c in range(4))
        for r in range(4)
    )


def verify_unitary_bfs():
    I2 = ((C1, C0), (C0, C1))
    Z2 = ((C1, C0), (C0, CM1))
    S2 = ((C1, C0), (C0, CI))
    H2 = ((CINV_S2, CINV_S2), (CINV_S2, c8_mul(CM1, CINV_S2)))
    SWAP4 = ((C1, C0, C0, C0), (C0, C0, C1, C0), (C0, C1, C0, C0), (C0, C0, C0, C1))
    CNOT01 = ((C1, C0, C0, C0), (C0, C1, C0, C0), (C0, C0, C0, C1), (C0, C0, C1, C0))
    CZ4 = ((C1, C0, C0, C0), (C0, C1, C0, C0), (C0, C0, C1, C0), (C0, C0, C0, CM1))

    U_SWAP = mat4_canon(SWAP4)
    U_CXSWAP = mat4_canon(mat4_mul(CNOT01, SWAP4))
    U_HSWAP = mat4_canon(mat4_mul(SWAP4, kron2(H2, H2)))
    U_CZ_Z1 = mat4_canon(mat4_mul(CZ4, kron2(I2, Z2)))
    U_SS_ZZ = mat4_canon(mat4_mul(kron2(S2, S2), kron2(Z2, Z2)))
    ID4 = mat4_canon(kron2(I2, I2))

    def bfs_u4(gens):
        seen = {ID4}
        q = deque([ID4])
        while q:
            cur = q.popleft()
            for g in gens:
                nxt = mat4_canon(mat4_mul(g, cur))
                if nxt not in seen:
                    seen.add(nxt)
                    q.append(nxt)
        return len(seen)

    return bfs_u4([U_SWAP, U_CXSWAP, U_HSWAP, U_CZ_Z1]), bfs_u4([U_SWAP, U_CXSWAP, U_HSWAP, U_CZ_Z1, U_SS_ZZ])


def main():
    acts = build_c4_helix_code_and_gadgets()
    print("1. Verified 20-qubit [[20, 2, 6]] C4-Helix +1 stabilizer invariance for all gadgets:")
    for name in ("SWAP", "CXSWAP", "HSWAP", "CZ_Z1", "SS_Z0Z1", "CZ_clean", "SS_clean"):
        print(f"   {name:9s} : (XI, IX, ZI, IZ) |-> ({', '.join(fmt_2q(w) for w in acts[name])})")

    ID2 = ((1, 0, 0, 0, 0), (0, 1, 0, 0, 0), (0, 0, 1, 0, 0), (0, 0, 0, 1, 0))
    aut_gens = [(k, acts[k]) for k in ("SWAP", "CXSWAP", "HSWAP", "CZ_Z1")]
    all_gens = aut_gens + [("SS_Z0Z1", acts["SS_Z0Z1"])]

    aut_seen = {ID2: []}
    q = deque([ID2])
    while q:
        cur = q.popleft()
        for gname, gc in aut_gens:
            nxt = compose_2q(cur, gc)
            if nxt not in aut_seen:
                aut_seen[nxt] = aut_seen[cur] + [gname]
                q.append(nxt)

    dist = {ID2: (0, 0)}
    best_word = {ID2: []}
    pq = [(0, 0, ID2)]
    while pq:
        sc, tl, cur = heapq.heappop(pq)
        if (sc, tl) > dist[cur]:
            continue
        for gname, gc in all_gens:
            nd = (sc + (1 if gname == "SS_Z0Z1" else 0), tl + 1)
            nxt = compose_2q(cur, gc)
            if nxt not in dist or nd < dist[nxt]:
                dist[nxt] = nd
                best_word[nxt] = best_word[cur] + [gname]
                heapq.heappush(pq, (nd[0], nd[1], nxt))

    hist = {}
    for sc, _ in dist.values():
        hist[sc] = hist.get(sc, 0) + 1
    max_len = max(tl for _, tl in dist.values())

    # Naive substitution across all 720 canonical Sp_4(F_2) lookup-table words
    ideal_gens = [
        ("SWAP", acts["SWAP"]),
        ("CXSWAP", acts["CXSWAP"]),
        ("HSWAP", acts["HSWAP"]),
        ("CZ", acts["CZ_clean"]),
        ("SS", acts["SS_clean"]),
    ]
    phys_sub = {
        "SWAP": acts["SWAP"],
        "CXSWAP": acts["CXSWAP"],
        "HSWAP": acts["HSWAP"],
        "CZ": acts["CZ_Z1"],
        "SS": acts["SS_Z0Z1"],
    }
    ideal_sub = dict(ideal_gens)
    s_dist = {symp_2q(ID2): (0, 0)}
    s_word = {symp_2q(ID2): []}
    pq_s = [(0, 0, symp_2q(ID2), ID2)]
    while pq_s:
        sc, tl, sk, cc = heapq.heappop(pq_s)
        if (sc, tl) > s_dist[sk]:
            continue
        for gn, gc in ideal_gens:
            nd = (sc + (1 if gn == "SS" else 0), tl + 1)
            nc = compose_2q(cc, gc)
            nk = symp_2q(nc)
            if nk not in s_dist or nd < s_dist[nk]:
                s_dist[nk] = nd
                s_word[nk] = s_word[sk] + [gn]
                heapq.heappush(pq_s, (nd[0], nd[1], nk, nc))

    pauli_dict = {}
    for px0 in range(2):
        for px1 in range(2):
            for pz0 in range(2):
                for pz1 in range(2):
                    lbl = fmt_2q((px0, px1, pz0, pz1, 0)).lstrip("+i")
                    pauli_dict[pauli_2q(px0, px1, pz0, pz1)] = lbl
                    assert pauli_2q(px0, px1, pz0, pz1) in aut_seen

    nontrivial_res = 0
    for sk, w in s_word.items():
        u_id, u_ph = ID2, ID2
        for tok in w:
            u_id = compose_2q(u_id, ideal_sub[tok])
            u_ph = compose_2q(u_ph, phys_sub[tok])
        if u_id != u_ph:
            nontrivial_res += 1

    # Check Fig. 2(d) circuit residual Pauli
    cx2 = compose_2q(acts["CXSWAP"], acts["CXSWAP"])
    fig2d_id, fig2d_ph = ID2, ID2
    for gi, gp in zip(
        [acts["HSWAP"], cx2, acts["SWAP"], acts["SS_clean"], cx2, acts["SWAP"], acts["CZ_clean"], acts["HSWAP"], acts["CZ_clean"]],
        [acts["HSWAP"], cx2, acts["SWAP"], acts["SS_Z0Z1"], cx2, acts["SWAP"], acts["CZ_Z1"], acts["HSWAP"], acts["CZ_Z1"]],
    ):
        fig2d_id = compose_2q(fig2d_id, gi)
        fig2d_ph = compose_2q(fig2d_ph, gp)
    assert compose_2q(fig2d_id, pauli_2q(0, 0, 0, 1)) == fig2d_ph

    aut_u4, nat_u4 = verify_unitary_bfs()
    assert len(aut_seen) == aut_u4 == 576
    assert len(dist) == nat_u4 == 11520
    assert hist == {0: 576, 1: 5184, 2: 5184, 3: 576}

    print(f"\n2. Symplectic lookup-table residual Pauli check:")
    print(f"   Nontrivial residual Pauli on {nontrivial_res} / 720 ({100*nontrivial_res/720:.2f}%) canonical Sp_4(F_2) words")
    print(f"   Fig. 2(d) compiled circuit residual Pauli: IZ (Z_1)")

    print(f"\n3. Two-way independent group order verification matched identically:")
    print(f"   |G_aut|    = {len(aut_seen)} (Method 1 normalizer) == {aut_u4} (Method 2 U(4)/U(1)) = 36 x 16")
    print(f"   |G_native| = {len(dist)} (Method 1 normalizer) == {nat_u4} (Method 2 U(4)/U(1)) = 720 x 16")
    print(f"   All 16 logical Paulis synthesized in G_aut (0 global-phase gates), max len = {max(len(aut_seen[p]) for p in pauli_dict)}")
    print(f"   Exact global-phase gate count distribution across Cl_2/U(1): {hist}, max word len = {max_len}")


if __name__ == "__main__":
    main()
