"""Exact p-adic solver for power-sum systems (B16 local certificates).
node(c, M, prec): find c integers y with sum y^k = M[k] mod p^prec[k], k = 1..6 (prec <= 0: no condition).
Split by residue r mod p: y = r + p z.  Class moments Z[r][k] = sum z^k satisfy the linear system
   sum_r sum_{k=1..j} C(j,k) r^(j-k) p^k Z[r][k] = M[j] - sum_r c_r r^j   (mod p^prec[j]),
solved over Z/p^N (Smith form by valuation pivoting).  Random solutions from the kernel feed the
children (count c_r, moments Z[r][k] mod p^(prec[k]-k)).  Randomized depth-first search with budgets."""
import random, math, itertools, sys
from math import comb

def vp(x, p):
    if x == 0: return 10**9
    v = 0
    while x % p == 0: x //= p; v += 1
    return v

def solve_mod(A, b, p, N):
    """all x (mod p^N) with A x = b (mod p^N); returns (x0, gens) or None.  A: m x n ints."""
    q = p**N; m = len(A); n = len(A[0]) if m else 0
    A = [[a % q for a in row] for row in A]; b = [x % q for x in b]
    # augmented elimination with row ops (tracked on b) and column ops (tracked in V)
    V = [[int(i == j) for j in range(n)] for i in range(n)]
    piv = []
    r = 0
    for _ in range(min(m, n)):
        best = None
        for i in range(r, m):
            for j in range(r, n):
                if A[i][j] % q:
                    v = vp(A[i][j], p)
                    if best is None or v < best[0]: best = (v, i, j)
        if best is None: break
        v, i, j = best
        A[r], A[i] = A[i], A[r]; b[r], b[i] = b[i], b[r]
        for row in A: row[r], row[j] = row[j], row[r]
        for row in V: row[r], row[j] = row[j], row[r]
        pv = A[r][r]; unit = pv // p**v; uinv = pow(unit, -1, q)
        # clear column below / above
        for i2 in range(m):
            if i2 != r and A[i2][r] % q:
                f = (A[i2][r] // p**v) * uinv % q
                A[i2] = [(x - f * y) % q for x, y in zip(A[i2], A[r])]; b[i2] = (b[i2] - f * b[r]) % q
        # clear row to the right (column ops)
        for j2 in range(n):
            if j2 != r and A[r][j2] % q:
                f = (A[r][j2] // p**v) * uinv % q
                for row in A: row[j2] = (row[j2] - f * row[r]) % q
                for row in V: row[j2] = (row[j2] - f * row[r]) % q
        piv.append(v); r += 1
    # now A = diag(p^piv * unit) on first r, zero elsewhere; solve D y = b
    for i in range(r, m):
        if b[i] % q: return None
    y = [0] * n; gens = []
    for i in range(r):
        v = piv[i]; unit = (A[i][i] // p**v) % q
        if b[i] % p**v: return None
        y[i] = (b[i] // p**v) * pow(unit, -1, q) % q
        if v > 0:
            g = [0] * n; g[i] = p**(N - v); gens.append(g)       # y_i + p^(N-v) t also solves
    for i in range(r, n):
        g = [0] * n; g[i] = 1; gens.append(g)
    x0 = [sum(V[a][c] * y[c] for c in range(n)) % q for a in range(n)]
    G = [[sum(V[a][c] * g[c] for c in range(n)) % q for a in range(n)] for g in gens]
    return x0, G

class Solver:
    def __init__(self, p, rng, node_budget=200):
        self.p = p; self.rng = rng; self.node_budget = node_budget; self.calls = 0
    def node(self, c, M, prec, depth=0):
        self.calls += 1
        p = self.p
        act = [k for k in range(1, 7) if prec[k] > 0]
        if not act: return [0] * c
        if c == 0:
            return [] if all(M[k] % p**prec[k] == 0 for k in act) else None
        P = max(prec[k] for k in act)
        if act == [1]:
            return [0] * (c - 1) + [M[1] % p**prec[1]]
        if c <= 2 and p**(P * c) <= 200000:
            for ys in itertools.product(range(p**P), repeat=c):
                if all((sum(y**k for y in ys) - M[k]) % p**prec[k] == 0 for k in act): return list(ys)
            return None
        N = P
        # all count vectors (or a sample), keep those whose linear system is solvable
        def comps(n, k):
            if k == 1: yield (n,); return
            for i in range(n + 1):
                for rest in comps(n - i, k - 1): yield (i,) + rest
        allc = list(comps(c, p)) if math.comb(c + p - 1, p - 1) <= 3000 else \
            [tuple(self.rng.choices(range(p), k=c).count(r) for r in range(p)) for _ in range(3000)]
        self.rng.shuffle(allc)
        good = []
        for cv in allc:
            counts = {r: cv[r] for r in range(p) if cv[r]}
            rs = sorted(counts)
            unknowns = [(r, k) for r in rs for k in range(1, 7)]
            rows, rhs = [], []
            for j in act:
                sc = p**(N - prec[j])
                rows.append([sc * (comb(j, k) * r**(j - k) * p**k if k <= j else 0) for (r, k) in unknowns])
                rhs.append(sc * (M[j] - sum(counts[r] * r**j for r in rs)))
            sol = solve_mod(rows, rhs, p, N)
            if sol is not None: good.append((counts, rs, unknowns, sol))
            if len(good) >= 40: break
        if not good: return None
        q = p**N
        for attempt in range(self.node_budget):
            counts, rs, unknowns, (x0, G) = self.rng.choice(good)
            x = list(x0)
            for g in G:
                t = self.rng.randrange(q)
                if t: x = [(a + t * b) % q for a, b in zip(x, g)]
            Z = {r: [counts[r]] + [x[unknowns.index((r, k))] for k in range(1, 7)] for r in rs}
            out = []; ok = True
            for r in sorted(rs, key=lambda r: counts[r]):
                cp = [0] + [prec[k] - k for k in range(1, 7)]
                sub = self.node(counts[r], Z[r], cp, depth + 1)
                if sub is None: ok = False; break
                out += [r + p * z for z in sub]
            if ok: return out
        return None

def targets(A, m, p, E):
    q = p**E; out = [m]
    from fractions import Fraction as Fr
    for j in range(1, 7):
        t = Fr(m, 7) * sum(a**j for a in A)
        out.append(int(t.numerator * pow(t.denominator, -1, q)) % q)
    return out

if __name__ == "__main__":
    import time
    A = [7 * u for u in (0, 0, 1, 1, 2, 3, 4)]
    for p, E in ((2, 7), (2, 12), (3, 4), (3, 7)):
        M = targets(A, 47, p, E)
        t0 = time.time(); best = None
        for seed in range(20):
            S = Solver(p, random.Random(seed), node_budget=60)
            B = S.node(47, M, [0] + [E] * 6)
            if B is not None: best = (seed, B); break
        if best:
            B = best[1]; ok = len(B) == 47 and all((sum(b**j for b in B) - M[j]) % p**E == 0 for j in range(1, 7))
            print(f"p={p} E={E}: found (seed {best[0]}, {time.time()-t0:.1f}s), exact check {ok}", flush=True)
        else:
            print(f"p={p} E={E}: not found ({time.time()-t0:.1f}s)", flush=True)
