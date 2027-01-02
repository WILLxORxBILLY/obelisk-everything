"""
Exact Q/Z cohomological solver for pointed G-crossed braided fusion categories
P in T(G, B_z) with P_e = B_z vs G-crossed braided zestings (Vec_G x B_z)^{(alpha, nu)}.

All arithmetic is 100% exact over Z and Q (Fraction). Zero floating point.
"""

from __future__ import annotations
from fractions import Fraction
from math import gcd
from typing import Dict, List, Tuple, Optional, Callable


# ---------------------------------------------------------------------------
# Exact integer linear algebra: Hermite / Smith Normal Form over Z
# ---------------------------------------------------------------------------

def frac_mod1(x: Fraction) -> Fraction:
    """Reduce a Fraction modulo 1 into [0, 1)."""
    n = x.numerator % x.denominator
    return Fraction(n, x.denominator)


def extended_gcd(a: int, b: int) -> Tuple[int, int, int]:
    """Return (g, x, y) with g >= 0 and a*x + b*y = g."""
    old_r, r = a, b
    old_s, s = 1, 0
    old_t, t = 0, 1
    while r != 0:
        q = old_r // r
        old_r, r = r, old_r - q * r
        old_s, s = s, old_s - q * s
        old_t, t = t, old_t - q * t
    if old_r < 0:
        old_r, old_s, old_t = -old_r, -old_s, -old_t
    return old_r, old_s, old_t


class ExactLinearSystemQZ:
    """
    Represents a linear system A * x = b (mod 1) over x in (Q/Z)^n,
    where A is an m x n integer matrix and b in Q^m.

    Uses sparse unit-pivot elimination first to reduce to a small core,
    then exact Smith Normal Form on the core.
    """

    def __init__(self, n_vars: int):
        self.n_vars = n_vars
        self.rows: List[Tuple[Dict[int, int], Fraction]] = []

    def add_eq(self, coeffs: Dict[int, int], rhs: Fraction = Fraction(0)):
        clean = {k: v for k, v in coeffs.items() if v != 0}
        rhs = frac_mod1(rhs)
        if not clean:
            if rhs != 0:
                self.rows.append(({}, rhs))
            return
        self.rows.append((clean, rhs))

    def _dedup_rows(self) -> List[Tuple[Dict[int, int], Fraction]]:
        seen = {}
        out = []
        for c, r in self.rows:
            if not c:
                if r != 0:
                    out.append((c, r))
                continue
            # canonicalize sign by smallest key
            k0 = min(c)
            if c[k0] < 0:
                c = {k: -v for k, v in c.items()}
                r = frac_mod1(-r)
            key = tuple(sorted(c.items()))
            if key in seen:
                if seen[key] != r:
                    # inconsistency 0 = r - seen[key]
                    out.append(({}, frac_mod1(r - seen[key])))
            else:
                seen[key] = r
                out.append((c, r))
        return out

    def solve(self) -> Tuple[bool, Optional[List[Fraction]], List[Tuple[int, List[Fraction]]], List[List[Fraction]]]:
        """
        Solve A x = b (mod 1) over x in (Q/Z)^n.
        Returns:
          (solvable, particular_solution, torsion_gens, free_gens)
        where:
          - particular_solution is a list of n Fractions in [0, 1) (or None if unsolvable)
          - torsion_gens is a list of (order d > 1, generator vector v in (Q/Z)^n)
            meaning d*v = 0 mod 1 and sum c_i v_i (c_i in Z/d_i Z) spans torsion part
          - free_gens is a list of integer basis vectors w in Z^n such that
            t * w (for any t in Q/Z) is in ker_{Q/Z}(A).
        """
        rows = self._dedup_rows()
        n = self.n_vars

        # Track eliminated variables: var -> (dict of remaining var -> coeff, const rhs)
        # Meaning x[var] = rhs + sum_{j} c[j] * x[j]  (mod 1)
        eliminated: List[Tuple[int, Dict[int, int], Fraction]] = []
        active_vars = set(range(n))

        # Sparse unit-pivot elimination
        # Maintain col -> set of row indices
        row_list = [dict(c) for c, _ in rows]
        rhs_list = [r for _, r in rows]
        alive_rows = set(range(len(row_list)))
        col_to_rows: Dict[int, set] = {j: set() for j in range(n)}
        for ri in alive_rows:
            if not row_list[ri]:
                if rhs_list[ri] != 0:
                    return False, None, [], []
                alive_rows.remove(ri)
                continue
            for j in row_list[ri]:
                col_to_rows[j].add(ri)

        # Iteratively pick a unit entry (+/-1) in a short row
        while True:
            best = None
            best_score = None
            for ri in alive_rows:
                rdict = row_list[ri]
                if not rdict:
                    continue
                rlen = len(rdict)
                if rlen > 8:
                    # still allow if nothing shorter, checked below
                    pass
                for j, val in rdict.items():
                    if val == 1 or val == -1:
                        score = (rlen, len(col_to_rows[j]))
                        if best_score is None or score < best_score:
                            best_score = score
                            best = (ri, j, val)
                            if rlen == 1:
                                break
                if best_score is not None and best_score[0] == 1:
                    break
            if best is None:
                break

            ri, piv_var, piv_val = best
            alive_rows.remove(ri)
            rdict = row_list[ri]
            rrhs = rhs_list[ri]
            for j in list(rdict.keys()):
                col_to_rows[j].discard(ri)

            # piv_val * x[piv_var] + sum_{j!=piv} rdict[j] x[j] = rrhs
            # => x[piv_var] = (piv_val * rrhs) + sum_{j!=piv} (-piv_val * rdict[j]) x[j]
            sub_rhs = frac_mod1(piv_val * rrhs)
            sub_coeffs = {j: -piv_val * v for j, v in rdict.items() if j != piv_var}

            eliminated.append((piv_var, sub_coeffs, sub_rhs))
            active_vars.remove(piv_var)

            # Substitute piv_var into all other alive rows containing it
            affected = list(col_to_rows[piv_var])
            col_to_rows[piv_var].clear()
            for rj in affected:
                if rj not in alive_rows:
                    continue
                rd = row_list[rj]
                coeff = rd.pop(piv_var)
                rhs_list[rj] = frac_mod1(rhs_list[rj] - coeff * sub_rhs)
                for k, v in sub_coeffs.items():
                    nv = rd.get(k, 0) + coeff * v
                    if nv == 0:
                        if k in rd:
                            del rd[k]
                            col_to_rows[k].discard(rj)
                    else:
                        if k not in rd:
                            col_to_rows[k].add(rj)
                        rd[k] = nv
                if not rd:
                    if rhs_list[rj] != 0:
                        return False, None, [], []
                    alive_rows.remove(rj)

        rem_vars = sorted(active_vars)
        rem_rows = [ri for ri in sorted(alive_rows) if row_list[ri]]
        m_rem = len(rem_rows)
        n_rem = len(rem_vars)
        var_to_idx = {v: i for i, v in enumerate(rem_vars)}

        # Dense SNF on the small remaining core matrix (m_rem x n_rem)
        if m_rem == 0:
            # All remaining variables are completely free!
            part_rem = [Fraction(0)] * n_rem
            torsion_rem: List[Tuple[int, List[Fraction]]] = []
            free_rem: List[List[Fraction]] = []
            for i in range(n_rem):
                vec = [Fraction(0)] * n_rem
                vec[i] = Fraction(1)
                free_rem.append(vec)
        else:
            A = [[0] * n_rem for _ in range(m_rem)]
            b_rem = [rhs_list[ri] for ri in rem_rows]
            for i, ri in enumerate(rem_rows):
                for v, c in row_list[ri].items():
                    A[i][var_to_idx[v]] = c
            D, U, V = smith_normal_form(A)
            # U * A * V = D, where D is diagonal
            # Transform b: Ub = U * b_rem (mod 1)
            Ub = [frac_mod1(sum(U[i][k] * b_rem[k] for k in range(m_rem))) for i in range(m_rem)]
            r = min(m_rem, n_rem)
            diag = [D[i][i] for i in range(r)]
            rank = sum(1 for d in diag if d != 0)
            # Check consistency on zero rows of D
            for i in range(rank, m_rem):
                if Ub[i] != 0:
                    return False, None, [], []
            # Particular solution in y-coordinates: y_i = Ub[i] / diag[i] for i < rank, 0 for i >= rank
            y_part = [Fraction(0)] * n_rem
            for i in range(rank):
                y_part[i] = frac_mod1(Ub[i] / diag[i])
            part_rem = [frac_mod1(sum(V[j][k] * y_part[k] for k in range(n_rem))) for j in range(n_rem)]
            # Torsion generators: for each i < rank with diag[i] > 1, y = e_i / diag[i]
            torsion_rem = []
            for i in range(rank):
                d = abs(diag[i])
                if d > 1:
                    vec = [frac_mod1(Fraction(V[j][i], d)) for j in range(n_rem)]
                    torsion_rem.append((d, vec))
            # Free generators: for each i >= rank, y = e_i
            free_rem = []
            for i in range(rank, n_rem):
                vec = [Fraction(V[j][i]) for j in range(n_rem)]
                free_rem.append(vec)

        # Back-substitute eliminated variables!
        def expand_particular(rem_vals: List[Fraction]) -> List[Fraction]:
            x = [Fraction(0)] * n
            for i, v in enumerate(rem_vars):
                x[v] = frac_mod1(rem_vals[i])
            for piv_var, sub_coeffs, sub_rhs in reversed(eliminated):
                val = sub_rhs + sum(c * x[j] for j, c in sub_coeffs.items())
                x[piv_var] = frac_mod1(val)
            return x

        def expand_hom_frac(rem_vals: List[Fraction]) -> List[Fraction]:
            x = [Fraction(0)] * n
            for i, v in enumerate(rem_vars):
                x[v] = frac_mod1(rem_vals[i])
            for piv_var, sub_coeffs, _ in reversed(eliminated):
                val = sum(c * x[j] for j, c in sub_coeffs.items())
                x[piv_var] = frac_mod1(val)
            return x

        def expand_hom_int(rem_vals: List[Fraction]) -> List[Fraction]:
            x = [Fraction(0)] * n
            for i, v in enumerate(rem_vars):
                x[v] = rem_vals[i]
            for piv_var, sub_coeffs, _ in reversed(eliminated):
                val = sum(c * x[j] for j, c in sub_coeffs.items())
                x[piv_var] = val
            return x

        part = expand_particular(part_rem)
        torsion = [(d, expand_hom_frac(vec)) for d, vec in torsion_rem]
        free = [expand_hom_int(vec) for vec in free_rem]

        # Self-verify particular solution and all generators on original rows!
        for c, rhs in self.rows:
            lhs = frac_mod1(sum(v * part[k] for k, v in c.items()))
            assert lhs == rhs, f"Particular solution failed check: {lhs} != {rhs}"
            for d, vec in torsion:
                assert frac_mod1(sum(v * vec[k] for k, v in c.items())) == 0
            for vec in free:
                assert sum(v * vec[k] for k, v in c.items()) == 0

        return True, part, torsion, free


def smith_normal_form(A_in: List[List[int]]) -> Tuple[List[List[int]], List[List[int]], List[List[int]]]:
    """
    Exact Smith Normal Form over Z: returns (D, U, V) with U * A_in * V = D,
    D diagonal with d_0 | d_1 | ... | d_{r-1} > 0, U in GL_m(Z), V in GL_n(Z).
    """
    m = len(A_in)
    n = len(A_in[0]) if m > 0 else 0
    A = [row[:] for row in A_in]
    U = [[1 if i == j else 0 for j in range(m)] for i in range(m)]
    V = [[1 if i == j else 0 for j in range(n)] for i in range(n)]

    def swap_rows(i, j):
        if i != j:
            A[i], A[j] = A[j], A[i]
            U[i], U[j] = U[j], U[i]

    def swap_cols(i, j):
        if i != j:
            for r in range(m):
                A[r][i], A[r][j] = A[r][j], A[r][i]
            for r in range(n):
                V[r][i], V[r][j] = V[r][j], V[r][i]

    def add_row(dst, src, mult):
        if mult == 0:
            return
        for c in range(n):
            A[dst][c] += mult * A[src][c]
        for c in range(m):
            U[dst][c] += mult * U[src][c]

    def add_col(dst, src, mult):
        if mult == 0:
            return
        for r in range(m):
            A[r][dst] += mult * A[r][src]
        for r in range(n):
            V[r][dst] += mult * V[r][src]

    def negate_row(i):
        for c in range(n):
            A[i][c] = -A[i][c]
        for c in range(m):
            U[i][c] = -U[i][c]

    def combine_rows(i, j, a, b, c, d):
        # row_i' = a*row_i + b*row_j; row_j' = c*row_i + d*row_j (ad-bc = +-1)
        for col in range(n):
            vi, vj = A[i][col], A[j][col]
            A[i][col] = a * vi + b * vj
            A[j][col] = c * vi + d * vj
        for col in range(m):
            vi, vj = U[i][col], U[j][col]
            U[i][col] = a * vi + b * vj
            U[j][col] = c * vi + d * vj

    def combine_cols(i, j, a, b, c, d):
        # col_i' = a*col_i + b*col_j; col_j' = c*col_i + d*col_j
        for row in range(m):
            vi, vj = A[row][i], A[row][j]
            A[row][i] = a * vi + b * vj
            A[row][j] = c * vi + d * vj
        for row in range(n):
            vi, vj = V[row][i], V[row][j]
            V[row][i] = a * vi + b * vj
            V[row][j] = c * vi + d * vj

    k = 0
    while k < m and k < n:
        # Find smallest nonzero entry in submatrix [k:, k:]
        best = None
        for i in range(k, m):
            for j in range(k, n):
                v = abs(A[i][j])
                if v != 0 and (best is None or v < best[0]):
                    best = (v, i, j)
                    if v == 1:
                        break
            if best is not None and best[0] == 1:
                break
        if best is None:
            break
        _, bi, bj = best
        swap_rows(k, bi)
        swap_cols(k, bj)
        if A[k][k] < 0:
            negate_row(k)

        while True:
            # Eliminate column k below k
            changed = False
            for i in range(k + 1, m):
                if A[i][k] != 0:
                    if A[i][k] % A[k][k] == 0:
                        q = A[i][k] // A[k][k]
                        add_row(i, k, -q)
                    else:
                        g, x, y = extended_gcd(A[k][k], A[i][k])
                        combine_rows(k, i, x, y, -A[i][k] // g, A[k][k] // g)
                        changed = True
            # Eliminate row k right of k
            for j in range(k + 1, n):
                if A[k][j] != 0:
                    if A[k][j] % A[k][k] == 0:
                        q = A[k][j] // A[k][k]
                        add_col(j, k, -q)
                    else:
                        g, x, y = extended_gcd(A[k][k], A[k][j])
                        combine_cols(k, j, x, y, -A[k][j] // g, A[k][k] // g)
                        changed = True
            if changed:
                continue
            # Check divisibility in submatrix [k+1:, k+1:]
            bad = None
            p = A[k][k]
            for i in range(k + 1, m):
                for j in range(k + 1, n):
                    if A[i][j] % p != 0:
                        bad = (i, j)
                        break
                if bad is not None:
                    break
            if bad is not None:
                add_row(k, bad[0], 1)
                continue
            break

        if A[k][k] < 0:
            negate_row(k)
        k += 1

    return A, U, V


# ---------------------------------------------------------------------------
# Finite group constructors
# ---------------------------------------------------------------------------

class FiniteGroup:
    def __init__(self, name: str, mul_table: List[List[int]]):
        self.name = name
        self.n = len(mul_table)
        self.mul = mul_table
        # identity must be 0
        for i in range(self.n):
            assert mul_table[0][i] == i and mul_table[i][0] == i
        self.inv = [0] * self.n
        for i in range(self.n):
            for j in range(self.n):
                if mul_table[i][j] == 0:
                    self.inv[i] = j
                    break
        # Check associativity
        for a in range(self.n):
            for b in range(self.n):
                ab = mul_table[a][b]
                for c in range(self.n):
                    assert mul_table[ab][c] == mul_table[a][mul_table[b][c]]

    def conj(self, x: int, g: int) -> int:
        """Right conjugation x^g = g^{-1} x g."""
        return self.mul[self.mul[self.inv[g]][x]][g]


def cyclic_group(m: int) -> FiniteGroup:
    return FiniteGroup(f"Z/{m}", [[(i + j) % m for j in range(m)] for i in range(m)])


def direct_product(G: FiniteGroup, H: FiniteGroup) -> FiniteGroup:
    n = G.n * H.n
    mul = [[0] * n for _ in range(n)]
    for g1 in range(G.n):
        for h1 in range(H.n):
            i = g1 * H.n + h1
            for g2 in range(G.n):
                for h2 in range(H.n):
                    j = g2 * H.n + h2
                    mul[i][j] = G.mul[g1][g2] * H.n + H.mul[h1][h2]
    return FiniteGroup(f"{G.name}x{H.name}", mul)


def symmetric_S3() -> FiniteGroup:
    # Elements: (s, r) with s in {0,1}, r in {0,1,2}; rep as s*3 + r, meaning s^s r^r with r*s = s*r^{-1}
    # Let's use explicit permutations of {0,1,2}
    perms = [
        (0, 1, 2),
        (1, 2, 0),
        (2, 0, 1),
        (1, 0, 2),
        (2, 1, 0),
        (0, 2, 1),
    ]
    idx = {p: i for i, p in enumerate(perms)}
    mul = [[idx[tuple(p[q[k]] for k in range(3))] for q in perms] for p in perms]
    return FiniteGroup("S3", mul)


def dihedral_D8() -> FiniteGroup:
    # (s, r) with s in {0,1}, r in {0,1,2,3}, idx = 4*s + r
    # (s1, r1)(s2, r2): r^a s = s r^{-a} => (s1, r1)(s2, r2) = (s1^s2, ((-1)^s2 * r1 + r2) mod 4)
    mul = [[0] * 8 for _ in range(8)]
    for s1 in range(2):
        for r1 in range(4):
            i = 4 * s1 + r1
            for s2 in range(2):
                for r2 in range(4):
                    j = 4 * s2 + r2
                    s = s1 ^ s2
                    r = ((-r1 if s2 else r1) + r2) % 4
                    mul[i][j] = 4 * s + r
    return FiniteGroup("D8", mul)


# ---------------------------------------------------------------------------
# Central extensions E = G x_alpha B_hat and symmetric pointed B_z
# ---------------------------------------------------------------------------

def enumerate_H2_cocycles(G: FiniteGroup, A: FiniteGroup) -> List[List[List[int]]]:
    """
    Enumerate normalized 2-cocycles alpha: G x G -> A (A abelian, trivial G-action),
    returning one representative per cohomology class in H^2(G, A).
    Works for small A = Z/m or Z/2 x Z/2.
    """
    # Decompose A into cyclic factors; here support Z/m directly via additive equations mod m
    # For general small abelian A, represent as product of cyclic factors.
    if A.name.startswith("Z/") and "x" not in A.name:
        m = A.n
        factors = [(m, lambda x: x, lambda x: x)]
    elif A.name == "Z/2xZ/2":
        factors = [
            (2, lambda x: x // 2, lambda v: v * 2),
            (2, lambda x: x % 2, lambda v: v),
        ]
    else:
        raise ValueError(f"Unsupported A: {A.name}")

    # Compute H^2(G, Z/m) for each cyclic factor using ExactLinearSystemQZ!
    factor_classes = []
    for m, _, _ in factors:
        # Unknowns: alpha(g, h) in (1/m)Z / Z for g, h in 1..G.n-1
        pairs = [(g, h) for g in range(1, G.n) for h in range(1, G.n)]
        pidx = {p: i for i, p in enumerate(pairs)}
        sys = ExactLinearSystemQZ(len(pairs))
        # m * alpha(g, h) = 0 mod 1
        for i in range(len(pairs)):
            sys.add_eq({i: m})
        # 2-cocycle: alpha(h, k) - alpha(gh, k) + alpha(g, hk) - alpha(g, h) = 0 mod 1
        for g in range(1, G.n):
            for h in range(1, G.n):
                for k in range(1, G.n):
                    c = {}
                    for pair, sgn in [
                        ((h, k), 1),
                        ((G.mul[g][h], k), -1),
                        ((g, G.mul[h][k]), 1),
                        ((g, h), -1),
                    ]:
                        if pair[0] != 0 and pair[1] != 0:
                            idx = pidx[pair]
                            c[idx] = c.get(idx, 0) + sgn
                    sys.add_eq(c)
        ok, _, tgens, fgens = sys.solve()
        assert ok and len(fgens) == 0
        # Enumerate all Z^2 cocycles (convert Fraction a/m to int mod m)
        # Better: quotient by B^2 coboundaries!
        # Let's just compute all cocycles and mod out by coboundaries (small G!)
        # Actually, compute Z^2 basis over Z/m and B^2 image directly!
        cocycles = []
        # Generate all elements from tgens
        def gen_all(idx_g, cur):
            if idx_g == len(tgens):
                cocycles.append(tuple(int((x * m).numerator // (x * m).denominator) % m for x in cur))
                return
            d, v = tgens[idx_g]
            for c_val in range(d):
                nxt = [frac_mod1(cur[i] + c_val * v[i]) for i in range(len(pairs))]
                gen_all(idx_g + 1, nxt)

        # If too many cocycles, reduce by B^2 first via modular linear algebra;
        # wait: for |G| <= 8, |B^2| <= m^7. Instead compute H^2 directly!
        # Even cleaner: quotient by coboundaries using a basis of B^2!
        # Wait: every coboundary is delta(f)(g, h) = f(h) - f(gh) + f(g) mod m for f: G\{0} -> Z/m.
        # We can form the matrix [B^2_cols | m*I] and test membership, or just enumerate if small.
        b2_vecs = []
        for g0 in range(1, G.n):
            vec = [0] * len(pairs)
            for i, (g, h) in enumerate(pairs):
                val = (1 if h == g0 else 0) - (1 if G.mul[g][h] == g0 else 0) + (1 if g == g0 else 0)
                vec[i] = val % m
            b2_vecs.append(vec)

        # Build quotient H^2 = Z^2 / B^2 cleanly using SNF!
        # Every element of Z^2 is sum_{j} c_j * z_j (mod m) where z_j are tgens * m (integer vectors mod m).
        # Wait: tgens already give Z^2 as direct sum of Z/d_j Z!
        # Even simpler: a vector v in (Z/m)^N is in B^2 iff there exists f in (Q/Z)^{G.n-1} with m*f=0 and delta(f)=v/m!
        def in_b2(vec_int: List[int]) -> bool:
            s2 = ExactLinearSystemQZ(G.n - 1)
            for g0 in range(G.n - 1):
                s2.add_eq({g0: m})
            for i, (g, h) in enumerate(pairs):
                c = {}
                for x, sgn in [(h, 1), (G.mul[g][h], -1), (g, 1)]:
                    if x != 0:
                        c[x - 1] = c.get(x - 1, 0) + sgn
                s2.add_eq(c, Fraction(vec_int[i], m))
            ok2, _, _, _ = s2.solve()
            return ok2

        # Extract a minimal generating set of H^2 by greedily checking representatives of tgens
        # Since tgens has small size? Wait for D8, |pairs|=49, tgens could have ~10 gens.
        # Better: solve for quotient using ExactLinearSystemQZ directly?
        # Wait: just reduce tgens modulo B^2!
        # Keep a list of chosen H^2 classes (for |G| <= 8, |H^2(G, Z/m)| <= 8!).
        reps: List[List[int]] = [[0] * len(pairs)]
        for d, v in tgens:
            v_int = [int((x * m).numerator // (x * m).denominator) % m for x in v]
            # Check if v_int is already represented in span(reps) + B^2
            new_reps = list(reps)
            for c_val in range(1, d):
                cand = [(c_val * v_int[i]) % m for i in range(len(pairs))]
                # Check if cand - r in B^2 for any existing r in reps
                # Wait: we want subgroup generated by reps and v_int modulo B^2
                # Add cand + r for all r in reps if not already equivalent to anything in new_reps
                for r in reps:
                    comb = [(r[i] + cand[i]) % m for i in range(len(pairs))]
                    if not any(in_b2([(comb[i] - ex[i]) % m for i in range(len(pairs))]) for ex in new_reps):
                        new_reps.append(comb)
            reps = new_reps

        # Convert each rep to G x G table
        tables = []
        for rep in reps:
            tbl = [[0] * G.n for _ in range(G.n)]
            for i, (g, h) in enumerate(pairs):
                tbl[g][h] = rep[i]
            tables.append(tbl)
        factor_classes.append(tables)

    # Cartesian product across factors of A
    res = []
    if len(factors) == 1:
        return factor_classes[0]
    else:
        for t0 in factor_classes[0]:
            for t1 in factor_classes[1]:
                tbl = [[t0[g][h] * 2 + t1[g][h] for h in range(G.n)] for g in range(G.n)]
                res.append(tbl)
        return res


def build_central_extension(G: FiniteGroup, A: FiniteGroup, alpha: List[List[int]]) -> Tuple[FiniteGroup, Callable[[int, int], int], List[int], List[int]]:
    """
    Build E = G x_alpha A with elements idx = g * A.n + a.
    Multiplication: (g1, a1) * (g2, a2) = (g1*g2, a1 + a2 + alpha(g1, g2)).
    Returns (E, encode(g, a), pi[x], phi_part[x]).
    """
    nE = G.n * A.n
    mul = [[0] * nE for _ in range(nE)]
    pi = [0] * nE
    phi_part = [0] * nE
    for g1 in range(G.n):
        for a1 in range(A.n):
            i = g1 * A.n + a1
            pi[i] = g1
            phi_part[i] = a1
            for g2 in range(G.n):
                for a2 in range(A.n):
                    j = g2 * A.n + a2
                    g3 = G.mul[g1][g2]
                    a3 = A.mul[A.mul[a1][a2]][alpha[g1][g2]]
                    mul[i][j] = g3 * A.n + a3
    E = FiniteGroup(f"{G.name}x_a({A.name})", mul)
    return E, (lambda g, a: g * A.n + a), pi, phi_part


def symmetric_braiding_Bz(A: FiniteGroup, z_hom: Callable[[int], int]) -> List[List[Fraction]]:
    """
    Symmetric braiding on B_z = C(A, q_z) where q_z(a) = (-1)^{z_hom(a)} (z_hom: A -> {0,1} homomorphism).
    c_{B_z}(a, b) = 1/2 if z_hom(a)=z_hom(b)=1 else 0 (mod 1).
    """
    c = [[Fraction(0)] * A.n for _ in range(A.n)]
    for a in range(A.n):
        for b in range(A.n):
            if z_hom(a) == 1 and z_hom(b) == 1:
                c[a][b] = Fraction(1, 2)
    return c


# ---------------------------------------------------------------------------
# Full G-crossed braided category solver on E = G x_alpha A with P_e = B_z
# ---------------------------------------------------------------------------

def solve_all_gcrossed_structures(
    G: FiniteGroup,
    A: FiniteGroup,
    alpha: List[List[int]],
    c_Bz: List[List[Fraction]],
    use_full_vars: bool = True,
):
    """
    Construct the exact Q/Z linear system for ALL normalized skeletal pointed
    G-crossed braided categories P = (E, pi, omega, c, mu, gamma) with P_e = B_z.

    Notice: we work in coordinates x = (g, a) in E = G x_alpha A.
    The G-action on objects is x^k = Z_k^{-1} x Z_k in E (uniquely forced!).
    """
    E, enc, pi, phi_part = build_central_extension(G, A, alpha)
    nE = E.n
    nG = G.n
    nA = A.n

    # Precompute x^k for x in E, k in G using Z_k = enc(k, 0)
    act = [[E.conj(x, enc(k, 0)) for k in range(nG)] for x in range(nE)]
    # Verify act doesn't depend on representative in E_k
    for x in range(nE):
        for y in range(nE):
            assert E.conj(x, y) == act[x][pi[y]]

    # Variable indexing:
    # omega(x, y, z) for x,y,z != 0 and NOT all in A (since omega|_{A^3} = 0)
    # c(x, y) for x,y != 0 and NOT both in A (since c|_{A^2} = c_Bz)
    # mu(k, x, y) for k != 0, x != 0, y != 0
    # gamma(g, h, x) for g != 0, h != 0, x != 0
    var_map: Dict[Tuple, int] = {}
    idx = 0

    def is_in_A(x: int) -> bool:
        return pi[x] == 0

    for x in range(1, nE):
        for y in range(1, nE):
            for z in range(1, nE):
                if is_in_A(x) and is_in_A(y) and is_in_A(z):
                    continue
                var_map[("w", x, y, z)] = idx
                idx += 1

    for x in range(1, nE):
        for y in range(1, nE):
            if is_in_A(x) and is_in_A(y):
                continue
            var_map[("c", x, y)] = idx
            idx += 1

    if use_full_vars:
        for k in range(1, nG):
            for x in range(1, nE):
                for y in range(1, nE):
                    var_map[("m", k, x, y)] = idx
                    idx += 1
        for g in range(1, nG):
            for h in range(1, nG):
                for x in range(1, nE):
                    var_map[("g", g, h, x)] = idx
                    idx += 1

    sys = ExactLinearSystemQZ(idx)

    def add_term(coeffs: Dict[int, int], rhs_acc: List[Fraction], key: Tuple, sgn: int):
        tag = key[0]
        if tag == "w":
            _, x, y, z = key
            if x == 0 or y == 0 or z == 0 or (is_in_A(x) and is_in_A(y) and is_in_A(z)):
                return
        elif tag == "c":
            _, x, y = key
            if x == 0 or y == 0:
                return
            if is_in_A(x) and is_in_A(y):
                # Known constant c_Bz[a][b], move to RHS with opposite sign!
                rhs_acc[0] = frac_mod1(rhs_acc[0] - sgn * c_Bz[phi_part[x]][phi_part[y]])
                return
        elif tag == "m":
            _, k, x, y = key
            if k == 0 or x == 0 or y == 0:
                return
        elif tag == "g":
            _, g, h, x = key
            if g == 0 or h == 0 or x == 0:
                return
        vi = var_map[key]
        coeffs[vi] = coeffs.get(vi, 0) + sgn

    # Helper if not use_full_vars: substitute mu and gamma from Axioms (5) and (6) using Z_k = enc(k, 0)
    def add_mu_term(coeffs, rhs_acc, k, x, y, sgn):
        if k == 0 or x == 0 or y == 0:
            return
        if use_full_vars:
            add_term(coeffs, rhs_acc, ("m", k, x, y), sgn)
        else:
            z = enc(k, 0)
            xk = act[x][k]
            yk = act[y][k]
            # mu_k(x, y) = w(z, x^k, y^k) - w(x, z, y^k) + w(x, y, z) + c(x, z) + c(y, z) - c(xy, z)
            add_term(coeffs, rhs_acc, ("w", z, xk, yk), sgn)
            add_term(coeffs, rhs_acc, ("w", x, z, yk), -sgn)
            add_term(coeffs, rhs_acc, ("w", x, y, z), sgn)
            add_term(coeffs, rhs_acc, ("c", x, z), sgn)
            add_term(coeffs, rhs_acc, ("c", y, z), sgn)
            add_term(coeffs, rhs_acc, ("c", E.mul[x][y], z), -sgn)

    def add_gamma_term(coeffs, rhs_acc, g, h, x, sgn):
        if g == 0 or h == 0 or x == 0:
            return
        if use_full_vars:
            add_term(coeffs, rhs_acc, ("g", g, h, x), sgn)
        else:
            y = enc(g, 0)
            z = enc(h, 0)
            xg = act[x][g]
            xgh = act[x][G.mul[g][h]]
            # gamma_{g,h}(x) = w(y, x^g, z) - w(y, z, x^{gh}) - w(x, y, z) + c(x^g, z) + c(x, y) - c(x, yz)
            add_term(coeffs, rhs_acc, ("w", y, xg, z), sgn)
            add_term(coeffs, rhs_acc, ("w", y, z, xgh), -sgn)
            add_term(coeffs, rhs_acc, ("w", x, y, z), -sgn)
            add_term(coeffs, rhs_acc, ("c", xg, z), sgn)
            add_term(coeffs, rhs_acc, ("c", x, y), sgn)
            add_term(coeffs, rhs_acc, ("c", x, E.mul[y][z]), -sgn)

    # 0. Pentagon for omega
    for a in range(1, nE):
        for b in range(1, nE):
            ab = E.mul[a][b]
            for c_ in range(1, nE):
                bc = E.mul[b][c_]
                for d in range(1, nE):
                    cd = E.mul[c_][d]
                    co: Dict[int, int] = {}
                    rh = [Fraction(0)]
                    add_term(co, rh, ("w", b, c_, d), 1)
                    add_term(co, rh, ("w", ab, c_, d), -1)
                    add_term(co, rh, ("w", a, bc, d), 1)
                    add_term(co, rh, ("w", a, b, cd), -1)
                    add_term(co, rh, ("w", a, b, c_), 1)
                    sys.add_eq(co, rh[0])

    # 5. Septagon (5): w(z, x^k, y^k) + c(x, z) - w(x, z, y^k) + c(y, z) + w(x, y, z) - mu_k(x, y) - c(xy, z) = 0
    for x in range(1, nE):
        for y in range(1, nE):
            xy = E.mul[x][y]
            for z in range(1, nE):
                k = pi[z]
                xk = act[x][k]
                yk = act[y][k]
                co = {}
                rh = [Fraction(0)]
                add_term(co, rh, ("w", z, xk, yk), 1)
                add_term(co, rh, ("c", x, z), 1)
                add_term(co, rh, ("w", x, z, yk), -1)
                add_term(co, rh, ("c", y, z), 1)
                add_term(co, rh, ("w", x, y, z), 1)
                add_mu_term(co, rh, k, x, y, -1)
                add_term(co, rh, ("c", xy, z), -1)
                sys.add_eq(co, rh[0])

    # 6. Septagon (6): w(y, z, x^{hk}) + gamma_{h,k}(x) + c(x, yz) + w(x, y, z) - c(x^h, z) - w(y, x^h, z) - c(x, y) = 0
    for x in range(1, nE):
        for y in range(1, nE):
            h = pi[y]
            xh = act[x][h]
            for z in range(1, nE):
                k = pi[z]
                hk = G.mul[h][k]
                xhk = act[x][hk]
                co = {}
                rh = [Fraction(0)]
                add_term(co, rh, ("w", y, z, xhk), 1)
                add_gamma_term(co, rh, h, k, x, 1)
                add_term(co, rh, ("c", x, E.mul[y][z]), 1)
                add_term(co, rh, ("w", x, y, z), 1)
                add_term(co, rh, ("c", xh, z), -1)
                add_term(co, rh, ("w", y, xh, z), -1)
                add_term(co, rh, ("c", x, y), -1)
                sys.add_eq(co, rh[0])

    # 4. Equivariance of braiding: -gamma_{h,g}(x) + mu_g(y, x^h) + c(x, y) + gamma_{g, h^g}(x) - c(x^g, y^g) - mu_g(x, y) = 0
    for g in range(1, nG):
        for x in range(1, nE):
            xg = act[x][g]
            for y in range(1, nE):
                h = pi[y]
                yg = act[y][g]
                xh = act[x][h]
                hg = G.conj(h, g)
                co = {}
                rh = [Fraction(0)]
                add_gamma_term(co, rh, h, g, x, -1)
                add_mu_term(co, rh, g, y, xh, 1)
                add_term(co, rh, ("c", x, y), 1)
                add_gamma_term(co, rh, g, hg, x, 1)
                add_term(co, rh, ("c", xg, yg), -1)
                add_mu_term(co, rh, g, x, y, -1)
                sys.add_eq(co, rh[0])

    # 1. Monoidality of T_g: w(x^g, y^g, z^g) + mu_g(x, y) + mu_g(xy, z) - mu_g(y, z) - mu_g(x, yz) - w(x, y, z) = 0
    for g in range(1, nG):
        for x in range(1, nE):
            xg = act[x][g]
            for y in range(1, nE):
                yg = act[y][g]
                xy = E.mul[x][y]
                for z in range(1, nE):
                    zg = act[z][g]
                    yz = E.mul[y][z]
                    co = {}
                    rh = [Fraction(0)]
                    add_term(co, rh, ("w", xg, yg, zg), 1)
                    add_mu_term(co, rh, g, x, y, 1)
                    add_mu_term(co, rh, g, xy, z, 1)
                    add_mu_term(co, rh, g, y, z, -1)
                    add_mu_term(co, rh, g, x, yz, -1)
                    add_term(co, rh, ("w", x, y, z), -1)
                    sys.add_eq(co, rh[0])

    # 2. Associativity of gamma: gamma_{k,h}(x) + gamma_{kh,g}(x) - gamma_{h,g}(x^k) - gamma_{k,hg}(x) = 0
    for k in range(1, nG):
        for h in range(1, nG):
            kh = G.mul[k][h]
            for g in range(1, nG):
                hg = G.mul[h][g]
                for x in range(1, nE):
                    xk = act[x][k]
                    co = {}
                    rh = [Fraction(0)]
                    add_gamma_term(co, rh, k, h, x, 1)
                    add_gamma_term(co, rh, kh, g, x, 1)
                    add_gamma_term(co, rh, h, g, xk, -1)
                    add_gamma_term(co, rh, k, hg, x, -1)
                    sys.add_eq(co, rh[0])

    # 3. Monoidality of gamma: gamma_{g,h}(x) + gamma_{g,h}(y) + mu_{gh}(x, y) - mu_h(x^g, y^g) - mu_g(x, y) - gamma_{g,h}(xy) = 0
    for g in range(1, nG):
        for h in range(1, nG):
            gh = G.mul[g][h]
            for x in range(1, nE):
                xg = act[x][g]
                for y in range(1, nE):
                    yg = act[y][g]
                    xy = E.mul[x][y]
                    co = {}
                    rh = [Fraction(0)]
                    add_gamma_term(co, rh, g, h, x, 1)
                    add_gamma_term(co, rh, g, h, y, 1)
                    add_mu_term(co, rh, gh, x, y, 1)
                    add_mu_term(co, rh, h, xg, yg, -1)
                    add_mu_term(co, rh, g, x, y, -1)
                    add_gamma_term(co, rh, g, h, xy, -1)
                    sys.add_eq(co, rh[0])

    ok, part, tgens, fgens = sys.solve()
    return E, enc, pi, phi_part, act, var_map, ok, part, tgens, fgens


def unpack_structure(E, G, A, pi, phi_part, act, c_Bz, var_map, vec: List[Fraction]):
    """Unpack solution vector into full tables (w, c, mu, gamma) and verify ALL 7 axioms!"""
    nE, nG = E.n, G.n
    enc = lambda g, a: g * A.n + a
    w = [[[Fraction(0)] * nE for _ in range(nE)] for _ in range(nE)]
    c = [[Fraction(0)] * nE for _ in range(nE)]
    for x in range(1, nE):
        for y in range(1, nE):
            if pi[x] == 0 and pi[y] == 0:
                c[x][y] = c_Bz[phi_part[x]][phi_part[y]]
            else:
                c[x][y] = vec[var_map[("c", x, y)]]
            for z in range(1, nE):
                if pi[x] == 0 and pi[y] == 0 and pi[z] == 0:
                    w[x][y][z] = Fraction(0)
                else:
                    w[x][y][z] = vec[var_map[("w", x, y, z)]]
    mu = [[[Fraction(0)] * nE for _ in range(nE)] for _ in range(nG)]
    gamma = [[[Fraction(0)] * nE for _ in range(nG)] for _ in range(nG)]
    for k in range(1, nG):
        z = enc(k, 0)
        for x in range(1, nE):
            xk = act[x][k]
            for y in range(1, nE):
                yk = act[y][k]
                if ("m", k, x, y) in var_map:
                    mu[k][x][y] = vec[var_map[("m", k, x, y)]]
                else:
                    mu[k][x][y] = frac_mod1(
                        w[z][xk][yk] - w[x][z][yk] + w[x][y][z]
                        + c[x][z] + c[y][z] - c[E.mul[x][y]][z]
                    )
    for g in range(1, nG):
        y = enc(g, 0)
        for h in range(1, nG):
            z = enc(h, 0)
            gh = G.mul[g][h]
            for x in range(1, nE):
                xg = act[x][g]
                xgh = act[x][gh]
                if ("g", g, h, x) in var_map:
                    gamma[g][h][x] = vec[var_map[("g", g, h, x)]]
                else:
                    gamma[g][h][x] = frac_mod1(
                        w[y][xg][z] - w[y][z][xgh] - w[x][y][z]
                        + c[xg][z] + c[x][y] - c[x][E.mul[y][z]]
                    )
    verify_all_7_axioms(E, G, pi, act, w, c, mu, gamma)
    return w, c, mu, gamma


def verify_all_7_axioms(E, G, pi, act, w, c, mu, gamma):
    nE, nG = E.n, G.n
    # 0. Pentagon
    for a in range(nE):
        for b in range(nE):
            ab = E.mul[a][b]
            for d1 in range(nE):
                bc = E.mul[b][d1]
                for d2 in range(nE):
                    assert frac_mod1(w[b][d1][d2] - w[ab][d1][d2] + w[a][bc][d2] - w[a][b][E.mul[d1][d2]] + w[a][b][d1]) == 0
    # 1. Monoidality of T_g
    for g in range(nG):
        for x in range(nE):
            for y in range(nE):
                for z in range(nE):
                    assert frac_mod1(w[act[x][g]][act[y][g]][act[z][g]] + mu[g][x][y] + mu[g][E.mul[x][y]][z] - mu[g][y][z] - mu[g][x][E.mul[y][z]] - w[x][y][z]) == 0
    # 2. Associativity of gamma
    for k in range(nG):
        for h in range(nG):
            for g in range(nG):
                for x in range(nE):
                    assert frac_mod1(gamma[k][h][x] + gamma[G.mul[k][h]][g][x] - gamma[h][g][act[x][k]] - gamma[k][G.mul[h][g]][x]) == 0
    # 3. Monoidality of gamma
    for g in range(nG):
        for h in range(nG):
            for x in range(nE):
                for y in range(nE):
                    assert frac_mod1(gamma[g][h][x] + gamma[g][h][y] + mu[G.mul[g][h]][x][y] - mu[h][act[x][g]][act[y][g]] - mu[g][x][y] - gamma[g][h][E.mul[x][y]]) == 0
    # 4. Equivariance of c
    for g in range(nG):
        for x in range(nE):
            for y in range(nE):
                h = pi[y]
                assert frac_mod1(-gamma[h][g][x] + mu[g][y][act[x][h]] + c[x][y] + gamma[g][G.conj(h, g)][x] - c[act[x][g]][act[y][g]] - mu[g][x][y]) == 0
    # 5. Septagon 5
    for x in range(nE):
        for y in range(nE):
            for z in range(nE):
                k = pi[z]
                assert frac_mod1(w[z][act[x][k]][act[y][k]] + c[x][z] - w[x][z][act[y][k]] + c[y][z] + w[x][y][z] - mu[k][x][y] - c[E.mul[x][y]][z]) == 0
    # 6. Septagon 6
    for x in range(nE):
        for y in range(nE):
            for z in range(nE):
                h, k = pi[y], pi[z]
                assert frac_mod1(w[y][z][act[x][G.mul[h][k]]] + gamma[h][k][x] + c[x][E.mul[y][z]] + w[x][y][z] - c[act[x][h]][z] - w[y][act[x][h]][z] - c[x][y]) == 0


# ---------------------------------------------------------------------------
# Equivalence tests against (Vec_G x B_z)^{(alpha, nu)}
# ---------------------------------------------------------------------------

def test_zesting_equivalence(
    G: FiniteGroup,
    A: FiniteGroup,
    alpha: List[List[int]],
    c_Bz: List[List[Fraction]],
    E: FiniteGroup,
    pi: List[int],
    phi_part: List[int],
    act: List[List[int]],
    wP, cP, muP, gammaP,
    fixed_nu: Optional[List[List[List[Fraction]]]] = None,
    fixed_J_zero: bool = False,
    F_perm: Optional[List[int]] = None,
) -> Tuple[bool, Optional[dict]]:
    """
    Test if there exist (nu, J, eta) making (F, J, eta): (Vec_G x B_z)^{(alpha, nu)} -> P
    a G-crossed braided equivalence!
    - If fixed_nu is given, nu is fixed to that table; otherwise we search over ALL valid zesting 3-cochains nu!
    - If fixed_J_zero is True, we enforce J = 0 (strict monoidal Phi).
    - F_perm defaults to identity on E (i.e., Phi(g, phi) = Z_g phi).
    """
    nE, nG = E.n, G.n
    if F_perm is None:
        F_perm = list(range(nE))

    # Unknowns:
    # nu(g1, g2, g3) for g1,g2,g3 != 0 (only if fixed_nu is None)
    # J(x, y) for x, y != 0 (only if not fixed_J_zero)
    # eta(k, x) for k != 0, x != 0
    vmap: Dict[Tuple, int] = {}
    idx = 0
    if fixed_nu is None:
        for g1 in range(1, nG):
            for g2 in range(1, nG):
                for g3 in range(1, nG):
                    vmap[("nu", g1, g2, g3)] = idx
                    idx += 1
    if not fixed_J_zero:
        for x in range(1, nE):
            for y in range(1, nE):
                vmap[("J", x, y)] = idx
                idx += 1
    for k in range(1, nG):
        for x in range(1, nE):
            vmap[("eta", k, x)] = idx
            idx += 1

    sys = ExactLinearSystemQZ(idx)

    def add_nu(co, rh, g1, g2, g3, sgn):
        if g1 == 0 or g2 == 0 or g3 == 0:
            return
        if fixed_nu is not None:
            rh[0] = frac_mod1(rh[0] - sgn * fixed_nu[g1][g2][g3])
        else:
            vi = vmap[("nu", g1, g2, g3)]
            co[vi] = co.get(vi, 0) + sgn

    def add_J(co, rh, x, y, sgn):
        if x == 0 or y == 0 or fixed_J_zero:
            return
        vi = vmap[("J", x, y)]
        co[vi] = co.get(vi, 0) + sgn

    def add_eta(co, rh, k, x, sgn):
        if k == 0 or x == 0:
            return
        vi = vmap[("eta", k, x)]
        co[vi] = co.get(vi, 0) + sgn

    # 1. Zesting cocycle condition on nu (if unknown):
    # d(nu)(g1,g2,g3,g4) = c_Bz(alpha(g1,g2), alpha(g3,g4))
    if fixed_nu is None:
        for g1 in range(1, nG):
            for g2 in range(1, nG):
                g12 = G.mul[g1][g2]
                for g3 in range(1, nG):
                    g23 = G.mul[g2][g3]
                    for g4 in range(1, nG):
                        g34 = G.mul[g3][g4]
                        co: Dict[int, int] = {}
                        rh = [c_Bz[alpha[g1][g2]][alpha[g3][g4]]]
                        add_nu(co, rh, g2, g3, g4, 1)
                        add_nu(co, rh, g12, g3, g4, -1)
                        add_nu(co, rh, g1, g23, g4, 1)
                        add_nu(co, rh, g1, g2, g34, -1)
                        add_nu(co, rh, g1, g2, g3, 1)
                        sys.add_eq(co, rh[0])

    # 2. Monoidal functor condition (M):
    # delta(J)(x, y, z) + w^D(x, y, z) = w^P(F(x), F(y), F(z))
    # where w^D(x, y, z) = c_Bz(alpha(pi(x), pi(y)), phi(z)) + nu(pi(x), pi(y), pi(z))
    for x in range(1, nE):
        gx = pi[x]
        for y in range(1, nE):
            gy = pi[y]
            xy = E.mul[x][y]
            for z in range(1, nE):
                gz = pi[z]
                yz = E.mul[y][z]
                co = {}
                rh = [frac_mod1(wP[F_perm[x]][F_perm[y]][F_perm[z]] - c_Bz[alpha[gx][gy]][phi_part[z]])]
                add_J(co, rh, y, z, 1)
                add_J(co, rh, xy, z, -1)
                add_J(co, rh, x, yz, 1)
                add_J(co, rh, x, y, -1)
                add_nu(co, rh, gx, gy, gz, 1)
                sys.add_eq(co, rh[0])

    # 3. Braiding compatibility (B):
    # J(y, x^h) - J(x, y) - eta_h(x) = c^P(F(x), F(y)) - c^D(x, y)
    # where h = pi[y], c^D(x, y) = c_Bz(phi(x), phi(y))
    for x in range(1, nE):
        for y in range(1, nE):
            h = pi[y]
            xh = act[x][h]
            co = {}
            rh = [frac_mod1(cP[F_perm[x]][F_perm[y]] - c_Bz[phi_part[x]][phi_part[y]])]
            add_J(co, rh, y, xh, 1)
            add_J(co, rh, x, y, -1)
            add_eta(co, rh, h, x, -1)
            sys.add_eq(co, rh[0])

    ok, part, tgens, fgens = sys.solve()
    if not ok:
        return False, None

    # Double-check ALL 4 equivalence conditions (M, B, monoidality of eta, compositor of eta)!
    nu_sol = [[[Fraction(0)] * nG for _ in range(nG)] for _ in range(nG)]
    if fixed_nu is not None:
        nu_sol = fixed_nu
    else:
        for g1 in range(1, nG):
            for g2 in range(1, nG):
                for g3 in range(1, nG):
                    nu_sol[g1][g2][g3] = part[vmap[("nu", g1, g2, g3)]]
    J_sol = [[Fraction(0)] * nE for _ in range(nE)]
    if not fixed_J_zero:
        for x in range(1, nE):
            for y in range(1, nE):
                J_sol[x][y] = part[vmap[("J", x, y)]]
    eta_sol = [[Fraction(0)] * nE for _ in range(nG)]
    for k in range(1, nG):
        for x in range(1, nE):
            eta_sol[k][x] = part[vmap[("eta", k, x)]]

    # Build zested D = (Vec_G x B_z)^{(alpha, nu_sol)} explicitly and check ALL axioms!
    wD = [[[frac_mod1(c_Bz[alpha[pi[x]][pi[y]]][phi_part[z]] + nu_sol[pi[x]][pi[y]][pi[z]])
            for z in range(nE)] for y in range(nE)] for x in range(nE)]
    cD = [[c_Bz[phi_part[x]][phi_part[y]] for y in range(nE)] for x in range(nE)]
    enc = lambda g, a: g * A.n + a
    muD = [[[Fraction(0)] * nE for _ in range(nE)] for _ in range(nG)]
    gammaD = [[[Fraction(0)] * nE for _ in range(nG)] for _ in range(nG)]
    for k in range(1, nG):
        z = enc(k, 0)
        for x in range(1, nE):
            for y in range(1, nE):
                muD[k][x][y] = frac_mod1(
                    wD[z][act[x][k]][act[y][k]] - wD[x][z][act[y][k]] + wD[x][y][z]
                    + cD[x][z] + cD[y][z] - cD[E.mul[x][y]][z]
                )
    for g in range(1, nG):
        y = enc(g, 0)
        for h in range(1, nG):
            z = enc(h, 0)
            for x in range(1, nE):
                gammaD[g][h][x] = frac_mod1(
                    wD[y][act[x][g]][z] - wD[y][z][act[x][G.mul[g][h]]] - wD[x][y][z]
                    + cD[act[x][g]][z] + cD[x][y] - cD[x][E.mul[y][z]]
                )
    verify_all_7_axioms(E, G, pi, act, wD, cD, muD, gammaD)
    # Verify ALL 4 G-crossed braided equivalence axioms!
    for x in range(nE):
        for y in range(nE):
            for z in range(nE):
                assert frac_mod1(wP[F_perm[x]][F_perm[y]][F_perm[z]] - wD[x][y][z] - (J_sol[y][z] - J_sol[E.mul[x][y]][z] + J_sol[x][E.mul[y][z]] - J_sol[x][y])) == 0
    for x in range(nE):
        for y in range(nE):
            h = pi[y]
            assert frac_mod1(cP[F_perm[x]][F_perm[y]] - cD[x][y] - (J_sol[y][act[x][h]] - J_sol[x][y] - eta_sol[h][x])) == 0
    for k in range(nG):
        for x in range(nE):
            for y in range(nE):
                assert frac_mod1(muP[k][F_perm[x]][F_perm[y]] - muD[k][x][y] - (J_sol[act[x][k]][act[y][k]] - J_sol[x][y] + eta_sol[k][E.mul[x][y]] - eta_sol[k][x] - eta_sol[k][y])) == 0
    for g in range(nG):
        for h in range(nG):
            for x in range(nE):
                assert frac_mod1(gammaP[g][h][F_perm[x]] - gammaD[g][h][x] - (eta_sol[G.mul[g][h]][x] - eta_sol[h][act[x][g]] - eta_sol[g][x])) == 0

    return True, {"nu": nu_sol, "J": J_sol, "eta": eta_sol}


def extract_nu_candidates(G, A, alpha, c_Bz, E, wP, cP):
    """
    Extract candidate nu_{g,h,k} from Lemma gcrossedpointed (v1) using section Z_g = (g, 0):
    1. nu_naive(g, h, k) = wP(Z_g, Z_h, Z_k)
    2. nu_braid_over(g, h, k) using c^P(alpha(g,h), Z_k)
    3. nu_braid_under(g, h, k) using -c^P(Z_k, alpha(g,h))
    """
    nG = G.n
    enc = lambda g, a: g * A.n + a
    nu_naive = [[[Fraction(0)] * nG for _ in range(nG)] for _ in range(nG)]
    nu_over = [[[Fraction(0)] * nG for _ in range(nG)] for _ in range(nG)]
    nu_under = [[[Fraction(0)] * nG for _ in range(nG)] for _ in range(nG)]
    for g in range(1, nG):
        for h in range(1, nG):
            for k in range(1, nG):
                Zg, Zh, Zk = enc(g, 0), enc(h, 0), enc(k, 0)
                Zgh, Zhk, Zghk = enc(G.mul[g][h], 0), enc(G.mul[h][k], 0), enc(G.mul[G.mul[g][h]][k], 0)
                agh = enc(0, alpha[g][h])
                aghk = enc(0, alpha[G.mul[g][h]][k])
                ahk = enc(0, alpha[h][k])
                ag_hk = enc(0, alpha[g][G.mul[h][k]])
                nu_naive[g][h][k] = wP[Zg][Zh][Zk]
                # Path comparison from (Z_g Z_h) Z_k to Z_g (Z_h Z_k):
                # Left: (Z_gh a_gh) Z_k --w(Z_gh,a_gh,Z_k)--> Z_gh (a_gh Z_k) --B--> Z_gh (Z_k a_gh)
                #       --w^{-1}(Z_gh,Z_k,a_gh)--> (Z_ghk a_gh,k) a_gh --w(Z_ghk,a_gh,k,a_gh)--> Z_ghk (a_gh,k a_gh)
                #       --c_Bz(a_gh,k,a_gh)--> Z_ghk (a_gh a_gh,k)
                # Right: Z_g (Z_hk a_hk) --w^{-1}(Z_g,Z_hk,a_hk)--> (Z_ghk a_g,hk) a_hk
                #       --w(Z_ghk,a_g,hk,a_hk)--> Z_ghk (a_g,hk a_hk) --c_Bz(a_g,hk,a_hk)--> Z_ghk (a_hk a_g,hk)
                # So nu = Right + w(Z_g,Z_h,Z_k) - Left!
                right = (
                    -wP[Zg][Zhk][ahk]
                    + wP[Zghk][ag_hk][ahk]
                    + c_Bz[alpha[g][G.mul[h][k]]][alpha[h][k]]
                )
                left_base = (
                    wP[Zgh][agh][Zk]
                    - wP[Zgh][Zk][agh]
                    + wP[Zghk][aghk][agh]
                    + c_Bz[alpha[G.mul[g][h]][k]][alpha[g][h]]
                )
                nu_over[g][h][k] = frac_mod1(right + wP[Zg][Zh][Zk] - (left_base + cP[agh][Zk]))
                nu_under[g][h][k] = frac_mod1(right + wP[Zg][Zh][Zk] - (left_base - cP[Zk][agh]))
    return {"naive": nu_naive, "over": nu_over, "under": nu_under}


def is_valid_zesting_nu(G, alpha, c_Bz, nu) -> bool:
    nG = G.n
    for g1 in range(1, nG):
        for g2 in range(1, nG):
            for g3 in range(1, nG):
                for g4 in range(1, nG):
                    lhs = frac_mod1(
                        nu[g2][g3][g4] - nu[G.mul[g1][g2]][g3][g4]
                        + nu[g1][G.mul[g2][g3]][g4] - nu[g1][g2][G.mul[g3][g4]]
                        + nu[g1][g2][g3]
                    )
                    if lhs != c_Bz[alpha[g1][g2]][alpha[g3][g4]]:
                        return False
    return True


def test_case(G: FiniteGroup, A: FiniteGroup, z_label: str, z_hom: Callable[[int], int], use_full_vars: bool = True):
    c_Bz = symmetric_braiding_Bz(A, z_hom)
    alphas = enumerate_H2_cocycles(G, A)
    print(f"\n=== G={G.name}, B_hat={A.name}, B_z={z_label} | |H^2(G, B_hat)|={len(alphas)} ===")
    for ai, alpha in enumerate(alphas):
        E, enc, pi, phi_part, act, var_map, ok, part, tgens, fgens = solve_all_gcrossed_structures(
            G, A, alpha, c_Bz, use_full_vars=use_full_vars
        )
        t_orders = [d for d, _ in tgens]
        print(f"  alpha[{ai}]: solvable={ok}, torsion={t_orders}, free_dim={len(fgens)}")
        if not ok:
            continue

        # Check particular + every torsion generator (and all combinations if small enough)
        total_comb = 1
        for d in t_orders:
            total_comb *= d
        print(f"    total torsion classes to inspect: {total_comb}")

        # Build test vectors: particular + combinations
        test_vecs = []
        if total_comb <= 256:
            def rec(i, cur):
                if i == len(tgens):
                    test_vecs.append(cur)
                    return
                d, v = tgens[i]
                for c_val in range(d):
                    nxt = [frac_mod1(cur[j] + c_val * v[j]) for j in range(len(cur))]
                    rec(i + 1, nxt)
            rec(0, part)
        else:
            test_vecs.append(part)
            for d, v in tgens:
                test_vecs.append([frac_mod1(part[j] + v[j]) for j in range(len(part))])

        fails_any_nu = 0
        fails_strict_J = 0
        fails_nu_naive = 0
        fails_nu_over = 0
        fails_nu_under = 0
        invalid_nu_over = 0
        invalid_nu_under = 0
        invalid_nu_naive = 0
        first_fail_any_nu = None

        for vi, vec in enumerate(test_vecs):
            wP, cP, muP, gammaP = unpack_structure(E, G, A, pi, phi_part, act, c_Bz, var_map, vec)
            ok_any, _ = test_zesting_equivalence(G, A, alpha, c_Bz, E, pi, phi_part, act, wP, cP, muP, gammaP)
            if not ok_any:
                fails_any_nu += 1
                if first_fail_any_nu is None:
                    first_fail_any_nu = (vi, wP, cP, muP, gammaP)

            ok_strict, _ = test_zesting_equivalence(G, A, alpha, c_Bz, E, pi, phi_part, act, wP, cP, muP, gammaP, fixed_J_zero=True)
            if not ok_strict:
                fails_strict_J += 1

            cands = extract_nu_candidates(G, A, alpha, c_Bz, E, wP, cP)
            for name, nu_c in cands.items():
                valid = is_valid_zesting_nu(G, alpha, c_Bz, nu_c)
                if not valid:
                    if name == "naive":
                        invalid_nu_naive += 1
                    elif name == "over":
                        invalid_nu_over += 1
                    else:
                        invalid_nu_under += 1
                else:
                    ok_c, _ = test_zesting_equivalence(G, A, alpha, c_Bz, E, pi, phi_part, act, wP, cP, muP, gammaP, fixed_nu=nu_c)
                    if not ok_c:
                        if name == "naive":
                            fails_nu_naive += 1
                        elif name == "over":
                            fails_nu_over += 1
                        else:
                            fails_nu_under += 1

        print(
            f"    checked={len(test_vecs)} | "
            f"FAIL(any nu, any J,eta)={fails_any_nu} | "
            f"FAIL(strict J=0)={fails_strict_J} | "
            f"nu_naive(inv={invalid_nu_naive}, fail={fails_nu_naive}) | "
            f"nu_over(inv={invalid_nu_over}, fail={fails_nu_over}) | "
            f"nu_under(inv={invalid_nu_under}, fail={fails_nu_under})"
        )
        if first_fail_any_nu is not None:
            print("    !!! FOUND COUNTEREXAMPLE TO EVEN GENERAL (any nu, any J, eta) WITH Phi=Id !!!")


if __name__ == "__main__":
    Z2 = cyclic_group(2)
    Z3 = cyclic_group(3)
    Z4 = cyclic_group(4)
    V4 = direct_product(Z2, Z2)

    # 1. G = Z/2, B_hat = Z/2 (Rep(Z/2) and sVec)
    test_case(Z2, Z2, "Rep(Z/2)", lambda a: 0, use_full_vars=True)
    test_case(Z2, Z2, "sVec", lambda a: a, use_full_vars=True)

    # 2. G = Z/2, B_hat = Z/4 (Rep(Z/4) and super-Tannakian)
    test_case(Z2, Z4, "Rep(Z/4)", lambda a: 0, use_full_vars=False)
    test_case(Z2, Z4, "sVec(Z/4)", lambda a: a % 2, use_full_vars=False)

    # 3. G = Z/2, B_hat = Z/2 x Z/2
    test_case(Z2, V4, "Rep(V4)", lambda a: 0, use_full_vars=False)
    test_case(Z2, V4, "sVec(V4)", lambda a: a % 2, use_full_vars=False)

    # 4. G = Z/3, B_hat = Z/2 (Rep(Z/2) and sVec)
    test_case(Z3, Z2, "Rep(Z/2)", lambda a: 0, use_full_vars=False)
    test_case(Z3, Z2, "sVec", lambda a: a, use_full_vars=False)

    # 5. G = Z/2 x Z/2, B_hat = Z/2 (Rep(Z/2) and sVec)
    test_case(V4, Z2, "Rep(Z/2)", lambda a: 0, use_full_vars=False)
    test_case(V4, Z2, "sVec", lambda a: a, use_full_vars=False)

    # 6. G = Z/4, B_hat = Z/2 (Rep(Z/2) and sVec)
    test_case(Z4, Z2, "Rep(Z/2)", lambda a: 0, use_full_vars=False)
    test_case(Z4, Z2, "sVec", lambda a: a, use_full_vars=False)
