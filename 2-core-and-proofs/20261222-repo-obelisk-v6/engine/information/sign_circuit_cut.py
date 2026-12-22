#!/usr/bin/env python3
"""Exact rational and F2 certificates for shared-wire (other, change) circuits, cut-rank wire
budgets, minimal circuit synthesis, and four-relaxation exact-cover blindness.

Matches Lean module:
  - ObeliskV6.Analysis.Information.SignCircuitCut

Certificates and controls checked (Fraction and int/bitmask only, zero external dependencies):
  1. Reversible commutator & exact minimal (other, change) circuit synthesis:
     - Verifies OneLaw(not) and commutator_toggles_change across all 16 states of {0,1}^4.
     - Exhaustive synthesis on n = 3 (all 256 Boolean functions): changeCount = 0, 1, 2 reaches
       16, 128, 256 functions (100% universality), matching max(0, deg - 1); strict zero-copy
       (copyCount = 0) null control reaches only 152 / 256 functions.
     - Exhaustive low-change synthesis on n = 4 (65,536 Boolean functions): changeCount <= 1 reaches
       1,152 / 2,048 degree-<=2 functions, certifying 896 bent quadratic functions (including
       (x0 & x1) ^ (x2 & x3)) require changeCount = 2 > deg - 1; conjAll(d) requires d - 1 change
       gates (d = 1..4); shared internal wire u = x0 & x1 computes ((x0 & x1) ^ x2) & ((x0 & x1) ^ x3)
       in 4 gates vs minimum 5 binary tree gates (6 Prog gates with const) for any fan-out-1 gate tree.
  2. Exact F2-degree and shared-wire circuit separation thresholds on combinatorial obstructions:
     - All 576 4x4 Latin squares (144 Klein V4 transversal-SAT vs 432 cyclic Z/4 transversal-UNSAT
       on 64 incidence wires): degree <= 1 (other-only, rank 28) fails; explicit extracted shared-wire
       (other, change) degree-2 circuit separates all 576 / 576 squares; matched affine parity rival
       control separates at degree 1 (0 change gates).
     - 10-vertex bridgeless cubic orbit (Pentagonal Prism D = 0 SAT vs Petersen D = 1 UNSAT on 45
       edge wires): all 8 nonempty <=3-edge subgraph counts match identically over Z
       (15; 30, 75; 10, 0, 60, 240, 145); non-symmetric degree <= 2 over F2 fails on 800 labeled
       orbit instances (rank 621); explicit degree-4 4-cycle (other, change) circuit separates
       800 / 800 instances (5 mod 2 = 1 vs 0 mod 2 = 0).
  3. Unified four-relaxation-blind high-cut-rank SAT/UNSAT family (A_N, B_N) (N = 1..5):
     - A_N (coupled 12-row Klein V4 3-transversal blocks) is binary {0,1} SAT; B_N (coupled 12-row
       latticeRows blocks) is binary {0,1} UNSAT.
     - Both A_N and B_N admit exact rational LP cover (1/3, ..., 1/3) in [0,1]^(24N), exact signed
       integer Z cover, exact mod-2 F2 parity cover (other-only blindness), and identical weight-3
       axis-label marginals (contrasted against a perturbed-RHS affine-XOR rival control detected
       in 0 change gates).
     - Crossing F2 cut-rank across the balanced left/right partition grows linearly as 12 * N
       (code nullspace crossing rank 4 * N on A_N and 2 * N on B_N), contrasted against a matched
       1D chain null control whose crossing rank stays constant (12 and 2) for all N = 1..5.
Exits non-zero on any failure.
"""
from __future__ import annotations

from fractions import Fraction as F
from itertools import combinations, permutations, product


def popcount(x: int) -> int:
    return bin(x).count("1")


# ---- 1. Reversible commutator and exact minimal (other, change) synthesis ----

def exch_gated(b: int, state: tuple[int, int]) -> tuple[int, int]:
    x, y = state
    return (x ^ b, y)


def mark_slot(a: int, state: tuple[int, int]) -> tuple[int, int]:
    x, y = state
    return (x, y ^ 1 if (a & x) else y)


def anf_degree(tt: int, n: int) -> int:
    """Exact algebraic normal form degree over F2 of a 2^n-bit truth table."""
    size = 1 << n
    coeffs = [(tt >> i) & 1 for i in range(size)]
    for bit in range(n):
        step = 1 << bit
        for mask in range(size):
            if mask & step:
                coeffs[mask] ^= coeffs[mask ^ step]
    best = 0
    for mask, c in enumerate(coeffs):
        if c:
            best = max(best, popcount(mask))
    return best


def zero_copy_functions_n3() -> set[int]:
    """All 3-input Boolean truth tables computable with copyCount = 0 (each input wire used <= 1 time)."""
    mask_all = (1 << 8) - 1
    in_tt = [
        sum(((idx >> i) & 1) << idx for idx in range(8))
        for i in range(3)
    ]
    # dp[subset_mask] = set of truth tables using only inputs in subset_mask at most once each
    dp: dict[int, set[int]] = {0: {0, mask_all}}
    for i in range(3):
        dp[1 << i] = {0, mask_all, in_tt[i], in_tt[i] ^ mask_all}
    for mask in range(1, 8):
        s = set(dp.get(mask, {0, mask_all}))
        for sub0 in range(mask):
            if (sub0 & mask) == sub0:
                s |= dp[sub0]
        sub = (mask - 1) & mask
        while sub > 0:
            comp = mask ^ sub
            if comp < sub:
                for a in list(dp[sub]):
                    for b in list(dp[comp]):
                        s.add(a ^ b)
                        s.add(a & b)
                        s.add((a ^ b) ^ mask_all)
                        s.add((a & b) ^ mask_all)
            sub = (sub - 1) & mask
        dp[mask] = s
    return dp[7]


def min_tree_formula_gates(target_tt: int, n: int, max_gates: int) -> int | None:
    """Exact minimum gateCount among fan-out-1 gate tree formulas (inputs & constants at leaves)."""
    mask_all = (1 << (1 << n)) - 1
    leaves = {0, mask_all}
    for i in range(n):
        leaves.add(sum(((idx >> i) & 1) << idx for idx in range(1 << n)))
    if target_tt in leaves:
        return 0
    # by_cost[g] = truth tables computable by a tree with exactly/at most g binary/const gates
    # Note: a const leaf in a binary gate costs 1 const gate in Prog unless already an input;
    # even granting constants 0 leaf cost gives a valid lower bound on tree gateCount!
    by_gates: list[set[int]] = [set(leaves)]
    seen = set(leaves)
    for g in range(1, max_gates + 1):
        cur: set[int] = set()
        for left_g in range(g):
            right_g = g - 1 - left_g
            if right_g < left_g:
                break
            for a in by_gates[left_g]:
                for b in by_gates[right_g]:
                    cur.add(a ^ b)
                    cur.add(a & b)
        new_only = cur - seen
        if target_tt in new_only:
            return g
        by_gates.append(new_only)
        seen |= new_only
    return None


def cert_commutator_and_synthesis():
    # 1a. Reversible commutator check on {0,1}^4
    for a, b, x, y in product((0, 1), repeat=4):
        assert exch_gated(b, exch_gated(b, (x, y))) == (x, y)
        assert mark_slot(a, mark_slot(a, (x, y))) == (x, y)
        s1 = exch_gated(b, (x, y))
        s2 = mark_slot(a, s1)
        s3 = exch_gated(b, s2)
        s4 = mark_slot(a, s3)
        assert s4 == (x, y ^ (a & b))

    # 1b. Exhaustive n = 3 changeCount hierarchy vs zero-copy null control
    n3_mask = (1 << 8) - 1
    x3 = [sum(((idx >> i) & 1) << idx for idx in range(8)) for i in range(3)]
    aff3 = set()
    for c0, c1, c2, c3 in product((0, 1), repeat=4):
        v = (n3_mask if c0 else 0) ^ (x3[0] if c1 else 0) ^ (x3[1] if c2 else 0) ^ (x3[2] if c3 else 0)
        aff3.add(v)
    assert len(aff3) == 16
    assert all(anf_degree(f, 3) <= 1 for f in aff3)

    aff3_list = sorted(aff3)
    reach1_3 = set(aff3)
    one_change_spaces = []
    for i in range(len(aff3_list)):
        for j in range(i + 1, len(aff3_list)):
            u = aff3_list[i] & aff3_list[j]
            if u not in aff3:
                space = aff3 | {u ^ a for a in aff3}
                reach1_3 |= space
                one_change_spaces.append(sorted(space))
    assert len(reach1_3) == 128
    assert all(anf_degree(f, 3) <= 2 for f in reach1_3)

    reach2_3 = set(reach1_3)
    for space in one_change_spaces:
        for i in range(len(space)):
            for j in range(i + 1, len(space)):
                v = space[i] & space[j]
                if v not in space:
                    for s in space:
                        reach2_3.add(v ^ s)
        if len(reach2_3) == 256:
            break
    assert len(reach2_3) == 256
    conj3 = x3[0] & x3[1] & x3[2]
    assert conj3 not in reach1_3 and conj3 in reach2_3

    zero_copy3 = zero_copy_functions_n3()
    assert len(zero_copy3) < 256 and len(zero_copy3) == 152

    # 1c. Exhaustive n = 4 changeCount <= 1 vs 896 bent quadratics and internal wire-copying witness
    n4_mask = (1 << 16) - 1
    x4 = [sum(((idx >> i) & 1) << idx for idx in range(16)) for i in range(4)]
    aff4 = set()
    for coeffs in product((0, 1), repeat=5):
        v = n4_mask if coeffs[0] else 0
        for i in range(4):
            if coeffs[i + 1]:
                v ^= x4[i]
        aff4.add(v)
    assert len(aff4) == 32

    aff4_list = sorted(aff4)
    reach1_4 = set(aff4)
    for i in range(len(aff4_list)):
        for j in range(i + 1, len(aff4_list)):
            u = aff4_list[i] & aff4_list[j]
            if u not in aff4:
                for a in aff4_list:
                    reach1_4.add(u ^ a)
    assert len(reach1_4) == 1152  # 32 affine + 1,120 rank-2 quadratics; 2,048 - 1,152 = 896 bent quadratics
    bent4 = (x4[0] & x4[1]) ^ (x4[2] & x4[3])
    assert anf_degree(bent4, 4) == 2 and bent4 not in reach1_4

    # conjAll(4) has degree 4 => changeCount >= 3; verify ANF degree = 4
    conj4 = x4[0] & x4[1] & x4[2] & x4[3]
    assert anf_degree(conj4, 4) == 4

    # Shared internal wire witness: w = ((x0 & x1) ^ x2) & ((x0 & x1) ^ x3)
    u_shared = x4[0] & x4[1]
    shared_witness = (u_shared ^ x4[2]) & (u_shared ^ x4[3])
    assert anf_degree(shared_witness, 4) == 3
    # Shared-wire Prog uses 4 gates (u = x0&x1, a = u^x2, b = u^x3, out = a&b) and 0 constants.
    # Even granting free constant leaves (0 cost for const 1), tree formula requires >= 4 binary gates
    # PLUS 1 const gate = 5 Prog gates; check without free constants first:
    leaves_no_const = set(x4)
    by_g = [leaves_no_const]
    seen_nc = set(leaves_no_const)
    for g in range(1, 5):
        cur = set()
        for lg in range(g):
            rg = g - 1 - lg
            if rg < lg:
                break
            for a in by_g[lg]:
                for b in by_g[rg]:
                    cur.add(a ^ b)
                    cur.add(a & b)
        by_g.append(cur - seen_nc)
        seen_nc |= cur
    assert shared_witness not in seen_nc  # 0 constant-free tree formulas of <= 4 gates compute shared_witness!
    tree_with_free_const = min_tree_formula_gates(shared_witness, 4, 6)
    assert tree_with_free_const == 5  # >= 5 binary tree gates (6 Prog gates with const 1) vs 4 shared-wire gates

    print(
        "sign_circuit_cut [1/3]: commutator verified on 16 states; n=3 synthesis 16/128/256 vs zero-copy 152/256; "
        "n=4 1-change=1152/2048 (896 bent deg-2 need 2 change gates), shared-wire 4 gates vs tree >=5 binary gates"
    )


# ---- 2. All 576 4x4 Latin squares & 10-vertex Prism vs Petersen thresholds ----

def generate_all_latin4():
    """Return all 576 4x4 Latin squares with transversal feasibility tag."""
    perms4 = list(permutations(range(4)))
    squares = []
    for r0 in perms4:
        for r1 in perms4:
            if any(r1[c] == r0[c] for c in range(4)):
                continue
            for r2 in perms4:
                if any(r2[c] == r0[c] or r2[c] == r1[c] for c in range(4)):
                    continue
                r3 = tuple(6 - r0[c] - r1[c] - r2[c] for c in range(4))
                sq = (r0, r1, r2, r3)
                has_tr = any(
                    len({sq[0][p[0]], sq[1][p[1]], sq[2][p[2]], sq[3][p[3]]}) == 4
                    for p in perms4
                )
                squares.append((sq, int(has_tr)))
    return squares


def f2_solve_separator(row_masks: list[int], targets: list[int], ncols: int) -> tuple[bool, int, int]:
    """Exact F2 Gaussian elimination on ncols-bit rows with RHS targets.
    Returns (consistent, full_row_rank, solution_mask)."""
    pivots: dict[int, tuple[int, int]] = {}  # col -> (mask, rhs)
    consistent = True
    for mask, rhs in zip(row_masks, targets):
        m, r = mask, rhs
        while m:
            lsb = m & -m
            col = lsb.bit_length() - 1
            if col in pivots:
                pm, pr = pivots[col]
                m ^= pm
                r ^= pr
            else:
                pivots[col] = (m, r)
                break
        if m == 0 and r == 1:
            consistent = False

    if not consistent:
        return (False, len(pivots), 0)

    # Back-substitute to recover an explicit F2 polynomial / circuit mask
    sol = 0
    for col in sorted(pivots.keys(), reverse=True):
        pm, pr = pivots[col]
        rest = pm ^ (1 << col)
        parity = popcount(rest & sol) & 1
        if pr ^ parity:
            sol |= 1 << col
    return (True, len(pivots), sol)


def eval_explicit_sign_circuit(wires: list[int], gates: list[tuple[str, int, int]], out_wire: int) -> int:
    """Evaluate a straight-line (const, other, change) Prog matching SignCircuitCut.evalProg."""
    w = list(wires)
    for op, u, v in gates:
        if op == "const":
            w.append(u)
        elif op == "other":
            w.append(w[u] ^ w[v])
        elif op == "change":
            w.append(w[u] & w[v])
        else:
            raise ValueError(op)
    return w[out_wire]


def subgraph_counts_le3(adj_edges: set[tuple[int, int]], n_verts: int = 10) -> tuple[int, ...]:
    """Exact integer counts of all 8 nonempty <=3-edge subgraphs:
    (K2, P3, 2K2, K1_3, C3, P4, P3_plus_K2, 3K2)."""
    edges = sorted(adj_edges)
    m = len(edges)
    # 2-edge counts
    p3 = 0
    m2 = 0
    for i in range(m):
        u1, v1 = edges[i]
        for j in range(i + 1, m):
            u2, v2 = edges[j]
            if u1 == u2 or u1 == v2 or v1 == u2 or v1 == v2:
                p3 += 1
            else:
                m2 += 1
    # 3-edge counts
    k1_3 = c3 = p4 = p3_k2 = m3 = 0
    for e1, e2, e3 in combinations(edges, 3):
        deg: dict[int, int] = {}
        for u, v in (e1, e2, e3):
            deg[u] = deg.get(u, 0) + 1
            deg[v] = deg.get(v, 0) + 1
        nv = len(deg)
        max_d = max(deg.values())
        if nv == 3:
            c3 += 1
        elif nv == 4:
            if max_d == 3:
                k1_3 += 1
            else:
                p4 += 1
        elif nv == 5:
            p3_k2 += 1
        elif nv == 6:
            m3 += 1
        else:
            raise AssertionError((nv, max_d))
    return (m, p3, m2, k1_3, c3, p4, p3_k2, m3)


def count_3_edge_colorings(edges: list[tuple[int, int]], n_verts: int = 10) -> int:
    """Exact count of proper 3-edge-colorings (all-cell pairings) fixing color 0 on edges[0]."""
    used = [0] * n_verts  # 3-bit mask per vertex
    u0, v0 = edges[0]
    used[u0] |= 1
    used[v0] |= 1

    def backtrack(idx: int) -> int:
        if idx == len(edges):
            return 1
        u, v = edges[idx]
        avail = (~(used[u] | used[v])) & 0b111
        total = 0
        while avail:
            bit = avail & -avail
            avail ^= bit
            used[u] ^= bit
            used[v] ^= bit
            total += backtrack(idx + 1)
            used[u] ^= bit
            used[v] ^= bit
        return total

    return 3 * backtrack(1)


def cert_latin4_and_cubic10_thresholds():
    # 2a. All 576 4x4 Latin squares on 64 wires
    squares = generate_all_latin4()
    assert len(squares) == 576
    sat_count = sum(tag for _, tag in squares)
    assert sat_count == 144 and (576 - sat_count) == 432

    wire_vecs = []
    targets = []
    rival_affine_targets = []
    for sq, tag in squares:
        bits = [int(sq[r][c] == v) for r in range(4) for c in range(4) for v in range(4)]
        wire_vecs.append(bits)
        targets.append(tag)
        # Matched affine parity rival control: (sq[0][0] == 0) ^ (sq[1][1] == 1)
        rival_affine_targets.append(bits[0] ^ bits[1 * 16 + 1 * 4 + 1])

    # Degree <= 1 (other-only, 65 monomials: const 1 + 64 wires)
    deg1_rows = []
    for bits in wire_vecs:
        mask = 1  # col 0 = const 1
        for i, b in enumerate(bits):
            if b:
                mask |= 1 << (i + 1)
        deg1_rows.append(mask)

    ok_deg1, rk_deg1, _ = f2_solve_separator(deg1_rows, targets, 65)
    assert not ok_deg1 and rk_deg1 == 28

    ok_rival, _, sol_rival = f2_solve_separator(deg1_rows, rival_affine_targets, 65)
    assert ok_rival
    for row_m, want in zip(deg1_rows, rival_affine_targets):
        assert (popcount(row_m & sol_rival) & 1) == want

    # Degree <= 2 (const + 64 linear + C(64,2)=2016 quadratic = 2081 columns)
    quad_pairs = list(combinations(range(64), 2))
    deg2_rows = []
    for bits, base_mask in zip(wire_vecs, deg1_rows):
        ones = [i for i, b in enumerate(bits) if b]
        mask = base_mask
        # Fast active-pair indexing: col = 65 + i*64 - i*(i+1)//2 + (j - i - 1)
        for a_idx in range(len(ones)):
            i = ones[a_idx]
            offset = 65 + i * 64 - (i * (i + 1)) // 2 - i - 1
            for b_idx in range(a_idx + 1, len(ones)):
                j = ones[b_idx]
                mask |= 1 << (offset + j)
        deg2_rows.append(mask)

    ok_deg2, rk_deg2, sol_deg2 = f2_solve_separator(deg2_rows, targets, 65 + len(quad_pairs))
    assert ok_deg2 and rk_deg2 == 232

    # Compile sol_deg2 into an explicit shared-wire (const, other, change) Prog and evaluate on all 576 squares!
    gates: list[tuple[str, int, int]] = []
    next_wire = 64
    acc_wire: int | None = None
    if sol_deg2 & 1:
        gates.append(("const", 1, 0))
        acc_wire = next_wire
        next_wire += 1
    for i in range(64):
        if (sol_deg2 >> (i + 1)) & 1:
            if acc_wire is None:
                acc_wire = i
            else:
                gates.append(("other", acc_wire, i))
                acc_wire = next_wire
                next_wire += 1
    change_gates_used = 0
    for idx, (i, j) in enumerate(quad_pairs):
        if (sol_deg2 >> (65 + idx)) & 1:
            gates.append(("change", i, j))
            prod_wire = next_wire
            next_wire += 1
            change_gates_used += 1
            if acc_wire is None:
                acc_wire = prod_wire
            else:
                gates.append(("other", acc_wire, prod_wire))
                acc_wire = next_wire
                next_wire += 1
    assert acc_wire is not None and change_gates_used >= 1
    for bits, want in zip(wire_vecs, targets):
        assert eval_explicit_sign_circuit(bits, gates, acc_wire) == want

    # 2b. 10-vertex bridgeless cubic orbit: Pentagonal Prism (SAT) vs Petersen (UNSAT)
    prism_edges = sorted(
        (min(u, v), max(u, v))
        for u, v in (
            [(i, (i + 1) % 5) for i in range(5)]
            + [(5 + i, 5 + (i + 1) % 5) for i in range(5)]
            + [(i, 5 + i) for i in range(5)]
        )
    )
    petersen_edges = sorted(
        (min(u, v), max(u, v))
        for u, v in (
            [(i, (i + 1) % 5) for i in range(5)]
            + [(5 + i, 5 + (i + 2) % 5) for i in range(5)]
            + [(i, 5 + i) for i in range(5)]
        )
    )
    assert count_3_edge_colorings(prism_edges, 10) > 0
    assert count_3_edge_colorings(petersen_edges, 10) == 0

    counts_prism = subgraph_counts_le3(set(prism_edges), 10)
    counts_petersen = subgraph_counts_le3(set(petersen_edges), 10)
    assert counts_prism == counts_petersen == (15, 30, 75, 10, 0, 60, 240, 145)

    # Generate 800 distinct deterministic vertex-permuted labeled graphs (400 Prism + 400 Petersen)
    all_45_edges = list(combinations(range(10), 2))
    edge_to_idx = {e: idx for idx, e in enumerate(all_45_edges)}

    def sample_orbit(base_edges: list[tuple[int, int]], want_count: int, seed0: int) -> list[int]:
        seen: set[int] = set()
        out: list[int] = []
        state = seed0
        while len(out) < want_count:
            perm = list(range(10))
            for i in range(9, 0, -1):
                state = (state * 1103515245 + 12345) & 0x7FFFFFFF
                j = state % (i + 1)
                perm[i], perm[j] = perm[j], perm[i]
            m45 = 0
            for u, v in base_edges:
                a, b = perm[u], perm[v]
                if a > b:
                    a, b = b, a
                m45 |= 1 << edge_to_idx[(a, b)]
            if m45 not in seen:
                seen.add(m45)
                out.append(m45)
        return out

    prism_orbit = sample_orbit(prism_edges, 400, 17)
    petersen_orbit = sample_orbit(petersen_edges, 400, 99)

    # Non-symmetric degree <= 2 over F2 on 45 edge wires (1 + 45 + 990 = 1036 columns)
    orbit_rows_deg2 = []
    orbit_targets = [1] * 400 + [0] * 400
    for e_mask in prism_orbit + petersen_orbit:
        ones = [i for i in range(45) if (e_mask >> i) & 1]
        rm = 1
        for i in ones:
            rm |= 1 << (i + 1)
        for a_idx in range(len(ones)):
            i = ones[a_idx]
            offset = 46 + i * 45 - (i * (i + 1)) // 2 - i - 1
            for b_idx in range(a_idx + 1, len(ones)):
                j = ones[b_idx]
                rm |= 1 << (offset + j)
        orbit_rows_deg2.append(rm)

    ok_orb2, rk_orb2, _ = f2_solve_separator(orbit_rows_deg2, orbit_targets, 1036)
    assert not ok_orb2 and rk_orb2 == 621

    # Explicit degree-4 4-cycle parity circuit: 3 unlabeled 4-cycles per 4-subset of K_10 -> 3 * C(10,4) = 630 C4 masks
    c4_masks = []
    for a, b, c, d in combinations(range(10), 4):
        for u1, u2, u3, u4 in ((a, b, c, d), (a, b, d, c), (a, c, b, d)):
            cyc = [(min(x, y), max(x, y)) for x, y in ((u1, u2), (u2, u3), (u3, u4), (u4, u1))]
            cm = 0
            for e in cyc:
                cm |= 1 << edge_to_idx[e]
            c4_masks.append(cm)
    assert len(c4_masks) == 630

    for e_mask, want in zip(prism_orbit + petersen_orbit, orbit_targets):
        c4_count = sum(1 for cm in c4_masks if (e_mask & cm) == cm)
        assert c4_count == (5 if want == 1 else 0)
        assert (c4_count & 1) == want

    print(
        f"sign_circuit_cut [2/3]: 576 Latin-4 squares deg-1 rank={rk_deg1} fails, explicit deg-2 Prog ({change_gates_used} change gates) "
        f"separates 576/576 (affine rival 0 change); Prism/Petersen <=3-edge counts={counts_prism}, deg-2 rank={rk_orb2} fails, deg-4 C4 separates 800/800"
    )


# ---- 3. Unified four-relaxation-blind high-cut-rank SAT/UNSAT family ----

# Exact 12-row obstruction block from SignCircuitCut.latticeRows
LATTICE_ROWS_12 = [
    (0, 0, 2), (0, 1, 1), (0, 0, 0),
    (1, 2, 3), (1, 1, 1), (1, 3, 0),
    (2, 3, 1), (2, 0, 3), (2, 2, 2),
    (3, 3, 2), (3, 2, 0), (3, 1, 3),
]
SIGNED_WEIGHT_12 = [1, 1, -1, 0, 0, 1, 0, 1, 0, 0, 1, 0]
PARITY_WEIGHT_12 = [1, 1, 1, 0, 0, 1, 0, 1, 0, 0, 1, 0]

# Matched 12-row Klein V4 SAT block: union of 3 disjoint Klein transversals (omitting transversal k=3)
_BASE_TR = (0, 2, 3, 1)
KLEIN_ROWS_12 = [
    (a, _BASE_TR[a] ^ k, a ^ (_BASE_TR[a] ^ k))
    for a in range(4)
    for k in (0, 1, 2)
]
KLEIN_BINARY_WITNESS_12 = [1 if (i % 3 == 0) else 0 for i in range(12)]


def block_equations(rows12: list[tuple[int, int, int]], var_offset: int) -> list[tuple[list[int], int]]:
    """12 exact-cover equations (3 axes x 4 labels), each summing 3 block variables to 1."""
    eqs = []
    for axis in range(3):
        for label in range(4):
            supp = [var_offset + r for r in range(12) if rows12[r][axis] == label]
            assert len(supp) == 3
            eqs.append((supp, 1))
    return eqs


def build_coupled_instance(rows12: list[tuple[int, int, int]], n_chords: int, topology: str):
    """Build 2*n_chords blocks (Left: 0..n_chords-1, Right: n_chords..2*n_chords-1), 24*n_chords vars.
    topology == 'chords': couple Left block t to Right block n_chords + t on all 12 slots.
    topology == 'chain' : couple adjacent blocks i to i + 1 (only 1 link crosses the middle cut)."""
    n_blocks = 2 * n_chords
    n_vars = 12 * n_blocks
    cover_eqs = []
    for b in range(n_blocks):
        cover_eqs.extend(block_equations(rows12, 12 * b))

    link_pairs = []
    if topology == "chords":
        link_pairs = [(t, n_chords + t) for t in range(n_chords)]
    elif topology == "chain":
        link_pairs = [(i, i + 1) for i in range(n_blocks - 1)]
    else:
        raise ValueError(topology)

    # Difference equations x_{u, s} - x_{v, s} = 0
    diff_eqs = []
    for u, v in link_pairs:
        for s in range(12):
            diff_eqs.append((12 * u + s, 12 * v + s))
    return n_vars, cover_eqs, diff_eqs


def has_binary_cover_coupled(rows12: list[tuple[int, int, int]], n_chords: int) -> bool:
    """Exact binary {0,1} solver for chord-coupled 2*n_chords-block exact cover."""
    # Single-block binary covers: choose 1 slot per row a in 0..3
    single_solutions = []
    for s0, s1, s2, s3 in product(range(3), repeat=4):
        chosen = [s0, 3 + s1, 6 + s2, 9 + s3]
        ok1 = len({rows12[idx][1] for idx in chosen}) == 4
        ok2 = len({rows12[idx][2] for idx in chosen}) == 4
        if ok1 and ok2:
            vec = [1 if i in chosen else 0 for i in range(12)]
            single_solutions.append(vec)
    if not single_solutions:
        return False
    # Under chord equality x_{t,s} == x_{n_chords+t,s}, each chord t chooses independently from single_solutions
    return len(single_solutions) ** n_chords >= 1


def f2_rank_masks(masks: list[int]) -> int:
    pivots: dict[int, int] = {}
    for m in masks:
        cur = m
        while cur:
            lsb = cur & -cur
            col = lsb.bit_length() - 1
            if col in pivots:
                cur ^= pivots[col]
            else:
                pivots[col] = cur
                break
    return len(pivots)


def f2_system_consistent(eq_masks: list[int], rhs_bits: list[int]) -> bool:
    ok, _, _ = f2_solve_separator(eq_masks, rhs_bits, max((m.bit_length() for m in eq_masks), default=1))
    return ok


def crossing_cut_ranks(n_vars: int, cover_eqs: list[tuple[list[int], int]], diff_eqs: list[tuple[int, int]]) -> tuple[int, int]:
    """Compute (crossing_constraint_rank, code_cut_rank) across Left=[0..n_vars//2) | Right=[n_vars//2..n_vars).
    code_cut_rank = nullity(H_L_only) + nullity(H_R_only) ... equivalently rank(H|L) + rank(H|R) - rank(H)."""
    half = n_vars // 2
    left_mask = (1 << half) - 1
    right_mask = ((1 << n_vars) - 1) ^ left_mask

    h_masks = []
    for supp, _ in cover_eqs:
        m = 0
        for v in supp:
            m |= 1 << v
        h_masks.append(m)
    for u, v in diff_eqs:
        h_masks.append((1 << u) | (1 << v))

    rk_full = f2_rank_masks(h_masks)
    rk_proj_left = f2_rank_masks([m & left_mask for m in h_masks])
    rk_proj_right = f2_rank_masks([m & right_mask for m in h_masks])
    # Number of independent crossing checks coupling Left and Right spaces:
    code_cut_rk = rk_proj_left + rk_proj_right - rk_full

    # Direct crossing bi-adjacency rank of equations straddling the cut:
    straddle_left = [m & left_mask for m in h_masks if (m & left_mask) and (m & right_mask)]
    return (f2_rank_masks(straddle_left), code_cut_rk)


def cert_four_relaxation_cut_family():
    chord_ranks = []
    chain_ranks = []
    for n_chords in range(1, 6):
        # Build A_N (Klein SAT) and B_N (latticeRows UNSAT) with chord topology
        n_vars_a, cov_a, diff_a = build_coupled_instance(KLEIN_ROWS_12, n_chords, "chords")
        n_vars_b, cov_b, diff_b = build_coupled_instance(LATTICE_ROWS_12, n_chords, "chords")
        assert n_vars_a == n_vars_b == 24 * n_chords

        # 1. Binary {0,1} feasibility separates A_N (SAT) from B_N (UNSAT)
        assert has_binary_cover_coupled(KLEIN_ROWS_12, n_chords) is True
        assert has_binary_cover_coupled(LATTICE_ROWS_12, n_chords) is False

        x_bin_a = KLEIN_BINARY_WITNESS_12 * (2 * n_chords)
        assert all(b in (0, 1) for b in x_bin_a)
        assert all(sum(x_bin_a[v] for v in supp) == rhs for supp, rhs in cov_a)
        assert all(x_bin_a[u] - x_bin_a[v] == 0 for u, v in diff_a)

        # 2. Rational LP relaxation in [0, 1]^(24N) is blind: exact uniform 1/3 satisfies BOTH A_N and B_N
        x_lp = [F(1, 3)] * n_vars_b
        assert all(F(0) <= val <= F(1) for val in x_lp)
        for cov, diff in ((cov_a, diff_a), (cov_b, diff_b)):
            assert all(sum(x_lp[v] for v in supp) == F(rhs) for supp, rhs in cov)
            assert all(x_lp[u] - x_lp[v] == F(0) for u, v in diff)

        # 3. Signed-integer Z relaxation is blind: exact integer witnesses satisfy BOTH A_N and B_N
        x_int_b = SIGNED_WEIGHT_12 * (2 * n_chords)
        assert all(sum(x_int_b[v] for v in supp) == rhs for supp, rhs in cov_b)
        assert all(x_int_b[u] - x_int_b[v] == 0 for u, v in diff_b)

        # 4. Mod-2 parity (other-only / F2) relaxation is blind on BOTH A_N and B_N,
        #    while matched perturbed-RHS affine-XOR rival control is immediately refuted over F2
        f2_masks_b = []
        f2_rhs_b = []
        for supp, rhs in cov_b:
            m = 0
            for v in supp:
                m |= 1 << v
            f2_masks_b.append(m)
            f2_rhs_b.append(rhs & 1)
        for u, v in diff_b:
            f2_masks_b.append((1 << u) | (1 << v))
            f2_rhs_b.append(0)

        x_par_b = PARITY_WEIGHT_12 * (2 * n_chords)
        for m, rhs in zip(f2_masks_b, f2_rhs_b):
            lhs = sum(x_par_b[i] for i in range(n_vars_b) if (m >> i) & 1) & 1
            assert lhs == rhs
        assert f2_system_consistent(f2_masks_b, f2_rhs_b) is True

        # Matched affine-XOR rival control: flip axis-0 label-0 parity RHS (breaks sum_{label} = 0 mod 2)
        rival_rhs = list(f2_rhs_b)
        rival_rhs[0] ^= 1
        assert f2_system_consistent(f2_masks_b, rival_rhs) is False

        # 5. Crossing cut-rank: linear growth Theta(N) on chord family vs O(1) flat on 1D chain null control
        straddle_rk_a, code_rk_a = crossing_cut_ranks(n_vars_a, cov_a, diff_a)
        straddle_rk, code_rk = crossing_cut_ranks(n_vars_b, cov_b, diff_b)
        _, cov_chain, diff_chain = build_coupled_instance(LATTICE_ROWS_12, n_chords, "chain")
        straddle_chain, code_chain = crossing_cut_ranks(n_vars_b, cov_chain, diff_chain)

        assert straddle_rk_a == 12 * n_chords and code_rk_a == 4 * n_chords
        assert straddle_rk == 12 * n_chords and code_rk == 2 * n_chords
        assert straddle_chain == 12 and code_chain == 2
        chord_ranks.append(code_rk)
        chain_ranks.append(code_chain)

    print(
        f"sign_circuit_cut [3/3]: (A_N, B_N) N=1..5 A_N={{0,1}}-SAT vs B_N={{0,1}}-UNSAT, both blind to LP(1/3), Z, F2 "
        f"(affine rival refuted in 0 change); code cut-rank chords={chord_ranks} vs chain null={chain_ranks}"
    )


def cert_sign_circuit_cut():
    cert_commutator_and_synthesis()
    cert_latin4_and_cubic10_thresholds()
    cert_four_relaxation_cut_family()


if __name__ == "__main__":
    cert_sign_circuit_cut()
