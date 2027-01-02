# every alternating form on F2^(2m) is the polar of B(x, R x) for R a product of turns
import random, sys, itertools
def mat_vec(M, v):   # M: list of column ints (images of basis vectors)
    r = 0; i = 0
    while v:
        if v & 1: r ^= M[i]
        v >>= 1; i += 1
    return r
def mat_mul(A, B): return [mat_vec(A, c) for c in B]
def ident(n): return [1 << i for i in range(n)]
def transpose(M, n): return [sum(((M[j] >> i) & 1) << j for j in range(n)) for i in range(n)]
def inverse(M, n):
    rows = [(M[j], 1 << j) for j in range(n)]   # columns as rows of the transpose problem: solve M X = I via columns
    # Gaussian elimination on [M | I] treating columns: find X with M X = I  =>  solve for each e_i
    A = transpose(M, n); aug = [(A[i], 1 << i) for i in range(n)]
    # row-reduce A (rows) with tags; we want A^-1 then transpose back
    piv = []
    for col in range(n):
        p = next((k for k in range(len(aug)) if k not in [q for q, _ in piv] and (aug[k][0] >> col) & 1), None)
        if p is None: raise ValueError("singular")
        piv.append((p, col))
        for k in range(len(aug)):
            if k != p and (aug[k][0] >> col) & 1: aug[k] = (aug[k][0] ^ aug[p][0], aug[k][1] ^ aug[p][1])
    Ainv = [0] * n
    for p, col in piv: Ainv[col] = aug[p][1]
    # Ainv rows: row col of A^-1 ... A^-1 as rows -> transpose gives (A^-1)^T = (M^T)^-1 ^T = M^-1 in column form
    return transpose(Ainv, n)
def Bform(m):
    def B(u, v):
        sw = ((v & int("01" * m, 2)) << 1) | ((v >> 1) & int("01" * m, 2)); return bin(u & sw).count("1") & 1
    return B
def solve_in(U, conds, B):
    """find w in span(U) with B(c, w) = target for (c, target) in conds"""
    # unknown coefficients over U basis
    rows = []
    for c, t in conds: rows.append((sum(B(c, U[j]) << j for j in range(len(U))), t))
    n = len(U); sol_rows = []
    piv = {}
    for r, t in rows:
        for col, (pr, pt) in piv.items():
            if (r >> col) & 1: r ^= pr; t ^= pt
        if r == 0:
            if t: return None
            continue
        col = (r & -r).bit_length() - 1
        for c2 in list(piv):
            pr, pt = piv[c2]
            if (pr >> col) & 1: piv[c2] = (pr ^ r, pt ^ t)
        piv[col] = (r, t)
    x = 0
    for col, (r, t) in piv.items():
        if t: x |= 1 << col
    return sum(U[j] for j in range(n) if (x >> j) & 1) and (lambda: None) and functools_reduce(U, x)
def functools_reduce(U, x):
    w = 0
    for j in range(len(U)):
        if (x >> j) & 1: w ^= U[j]
    return w
def realize(m, A, rng):
    """A: alternating form (list of row ints, symmetric, zero diagonal). Returns the list of turn vectors whose product R has polar(B(x,Rx)) = A."""
    n = 2 * m; B = Bform(m)
    J = [(1 << (i ^ 1)) for i in range(n)]            # B(x, y) = x^T J y, J swaps 2i <-> 2i+1
    Acols = transpose(A, n)
    S = mat_mul(J, Acols)                             # J S = A  ->  S = J A (J^-1 = J)
    U = ident(n); avec, bvec = [], []
    while U:
        # a vector of largest order in U
        best = None
        for _ in range(60):
            v = 0
            while v == 0:
                v = 0
                for u in U:
                    if rng.random() < 0.5: v ^= u
            kry = [v]; basis = [v]
            while True:
                nv = mat_vec(S, kry[-1]); r = nv
                for b in sorted(basis, reverse=True): r = min(r, r ^ b)
                if r == 0: break
                kry.append(nv); basis.append(r)
            if best is None or len(kry) > len(best): best = kry
        C = best; k = len(C)
        w = solve_in(U, [(C[i], 1 if i == k - 1 else 0) for i in range(k)], B)
        Cp = [w]
        for _ in range(k - 1): Cp.append(mat_vec(S, Cp[-1]))
        # dual basis of span(Cp) to C
        d = []
        for i in range(k):
            di = solve_in(Cp, [(C[j], 1 if j == i else 0) for j in range(k)], B); assert di is not None; d.append(di)
        avec += C; bvec += d
        # complement of span(C + d) in U
        W = C + d
        U = [u for u in [solve_in(U, [(x, 0) for x in W], B)] if u] if False else orth_complement(U, W, B)
    # in basis (a_1..a_m, b_1..b_m): S acts as diag(T, T^t)
    P = avec + bvec                                    # columns
    Pinv = inverse(P, n)
    S0 = mat_mul(Pinv, mat_mul(S, P))
    T = [S0[j] & ((1 << m) - 1) for j in range(m)]     # top-left block, columns
    assert all((S0[j] >> m) == 0 for j in range(m)), "not block"
    # symmetric H with H T = T^t H, invertible: solve linearly
    H = sym_similarity(T, m, rng)
    Lm = inverse(H, m); Km = mat_mul(H, T)
    assert transpose(Km, m) == Km and transpose(Lm, m) == Lm
    # turns: N = [[I, L],[0, I]] and M = [[I, 0],[K, I]] in hyperbolic coordinates, as products of transvections
    turns = sym_turns(Lm, m, "a") + sym_turns(Km, m, "b")   # R0 = M N: apply N first, then M -> product order: turns list applied left to right on vectors
    # map to standard coordinates
    std = [mat_vec(P, v) for v in turns]
    return std, S, P
def orth_complement(U, W, B):
    # vectors in span(U) orthogonal to all of W
    n = len(U); rows = [sum(B(w, U[j]) << j for j in range(n)) for w in W]
    # nullspace of rows (as linear map from coefficient vectors)
    piv = {}
    for r in rows:
        for col, pr in piv.items():
            if (r >> col) & 1: r ^= pr
        if r == 0: continue
        col = (r & -r).bit_length() - 1
        for c2 in list(piv):
            if (piv[c2] >> col) & 1: piv[c2] ^= r
        piv[col] = r
    free = [j for j in range(n) if j not in piv]; out = []
    for f in free:
        x = 1 << f
        for col, r in piv.items():
            if (r >> f) & 1: x |= 1 << col
        out.append(functools_reduce(U, x))
    return out
def sym_similarity(T, m, rng):
    # unknowns: symmetric H (entries i<=j); equations H T = T^t H
    idx = {}; 
    for i in range(m):
        for j in range(i, m): idx[(i, j)] = len(idx)
    def Hij(i, j): return idx[(min(i, j), max(i, j))]
    Tt = transpose(T, m)
    eqs = []
    for i in range(m):
        for j in range(m):
            # (H T)_{ij} = sum_l H_il T_lj ; (T^t H)_{ij} = sum_l T^t_il H_lj = sum_l T_li H_lj
            e = 0
            for l in range(m):
                if (T[j] >> l) & 1: e ^= 1 << Hij(i, l)
                if (T[i] >> l) & 1: e ^= 1 << Hij(l, j)
            eqs.append(e)
    # nullspace
    nv = len(idx); piv = {}
    for r in eqs:
        for col, pr in piv.items():
            if (r >> col) & 1: r ^= pr
        if r == 0: continue
        col = (r & -r).bit_length() - 1
        for c2 in list(piv):
            if (piv[c2] >> col) & 1: piv[c2] ^= r
        piv[col] = r
    free = [j for j in range(nv) if j not in piv]; basis = []
    for f in free:
        x = 1 << f
        for col, r in piv.items():
            if (r >> f) & 1: x |= 1 << col
        basis.append(x)
    for _ in range(2000):
        x = 0
        for b in basis:
            if rng.random() < 0.5: x ^= b
        H = [0] * m
        for (i, j), k in idx.items():
            if (x >> k) & 1: H[j] |= 1 << i; H[i] |= 1 << j
        try: inverse(H, m); return H
        except ValueError: pass
    raise RuntimeError("no invertible symmetric similarity found")
def sym_turns(Sy, m, side):
    """[[I, Sy],[0, I]] (side a: moves b into a) or [[I,0],[Sy,I]] (side b) as a product of transvections in hyperbolic coordinates.
    Coordinates: bits 0..m-1 = a_i, bits m..2m-1 = b_i; B(a_i, b_j) = delta_ij."""
    out = []
    base = (lambda i: 1 << i) if side == "a" else (lambda i: 1 << (m + i))
    # transvection by v: y -> y + B(v,y) v. For v = b_i: a_i -> a_i + b_i (that is [[I,0],[E_ii,I]] in (a,b) block form)
    # so vectors b give the lower block (side "b"), vectors a give the upper block (side "a").
    rem = [Sy[j] for j in range(m)]
    for i in range(m):
        for j in range(i + 1, m):
            if (rem[j] >> i) & 1:
                out += [base(i) ^ base(j), base(i), base(j)]
                rem[j] ^= 1 << i; rem[i] ^= 1 << j      # the three turns add E_ij + E_ji; their diagonal parts cancel
    for i in range(m):
        if (rem[i] >> i) & 1: out.append(base(i)); rem[i] ^= 1 << i
    return out
def product(m, turns, B):
    n = 2 * m; R = ident(n)
    for v in turns:   # R <- T_v R (apply turns in order)
        R = [c ^ (v if B(v, c) else 0) for c in R]
    return R
if __name__ == "__main__":
    rng = random.Random(1)
    for m in range(1, 7):
        n = 2 * m; B = Bform(m); ok = 0; tries = 300 if m > 3 else None
        forms = []
        if m <= 3:
            pairs = [(i, j) for i in range(n) for j in range(i + 1, n)]
            for bits in range(1 << len(pairs)):
                A = [0] * n
                for k, (i, j) in enumerate(pairs):
                    if (bits >> k) & 1: A[i] |= 1 << j; A[j] |= 1 << i
                forms.append(A)
        else:
            for _ in range(tries):
                A = [0] * n
                for i in range(n):
                    for j in range(i + 1, n):
                        if rng.random() < 0.5: A[i] |= 1 << j; A[j] |= 1 << i
                forms.append(A)
        maxturns = 0
        for A in forms:
            turns, S, P = realize(m, A, rng)
            R = product(m, turns, B)
            # polar of q(x) = B(x, R x) on basis pairs
            q = lambda x: B(x, mat_vec(R, x))
            good = all(q((1 << i) ^ (1 << j)) ^ q(1 << i) ^ q(1 << j) == ((A[i] >> j) & 1) for i in range(n) for j in range(i + 1, n))
            ok += good; maxturns = max(maxturns, len(turns))
        print(f"{n} answers: {ok} of {len(forms)} alternating forms {'(all)' if m <= 3 else '(random)'} realized; most turns used {maxturns}")
