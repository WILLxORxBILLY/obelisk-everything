"""Reviewer's own exact linear algebra (tracker #226 adversary). Written from the statement sheet only;
nothing imported from the owner's VERIFICATION/ code.

Convention (STATEMENTS section 0 / DERIVATION section 0): Q[y][x] = rate x -> y, columns sum to 0.
A reading is a row vector h; it moves to hQ.  The least closed observation containing rows R is the
Krylov space span{R Q^k}."""
from fractions import Fraction as F
from collections import deque


class Basis:
    """Incremental row-echelon basis over the rationals."""
    def __init__(self, N):
        self.N = N
        self.rows = []      # list of (pivot, row) with row[pivot] == 1
    def reduce(self, v):
        v = list(v)
        for p, r in self.rows:
            c = v[p]
            if c:
                for t in range(self.N):
                    if r[t]:
                        v[t] -= c * r[t]
        return v
    def add(self, v):
        v = self.reduce(v)
        for p in range(self.N):
            if v[p]:
                c = v[p]
                v = [x / c for x in v]
                # keep fully reduced
                new = []
                for q, r in self.rows:
                    if r[p]:
                        cc = r[p]
                        r = [a - cc * b for a, b in zip(r, v)]
                    new.append((q, r))
                self.rows = new + [(p, v)]
                return True
        return False
    def contains(self, v):
        return not any(self.reduce(v))
    def __len__(self):
        return len(self.rows)


def rowmul(h, Q):
    N = len(Q)
    return [sum(h[y] * Q[y][x] for y in range(N) if h[y] and Q[y][x]) for x in range(N)]


def krylov(rows, Q):
    N = len(Q)
    B = Basis(N)
    queue = deque()
    for r in rows:
        if B.add(r):
            queue.append(list(r))
    out = [list(r) for r in queue]
    while queue:
        h = queue.popleft()
        g = rowmul(h, Q)
        if B.add(g):
            queue.append(g)
            out.append(g)
    return B, out


def rank(rows, N):
    B = Basis(N)
    for r in rows:
        B.add(r)
    return len(B)


def is_closed(rows, Q):
    N = len(Q)
    B = Basis(N)
    for r in rows:
        B.add(r)
    return all(B.contains(rowmul(r, Q)) for r in rows)


def generator(N, rates):
    """rates: dict (x, y) -> r(x->y)."""
    Q = [[F(0)] * N for _ in range(N)]
    for (x, y), r in rates.items():
        if r:
            Q[y][x] += r
            Q[x][x] -= r
    return Q


def reach(N, rates, start, allowed=None):
    adj = [[] for _ in range(N)]
    for (x, y), r in rates.items():
        if r > 0:
            adj[x].append(y)
    seen = {start}
    st = [start]
    while st:
        a = st.pop()
        for b in adj[a]:
            if b not in seen and (allowed is None or b in allowed):
                seen.add(b)
                st.append(b)
    return seen


def irreducible(N, rates):
    if len(reach(N, rates, 0)) != N:
        return False
    rev = {(y, x): r for (x, y), r in rates.items()}
    return len(reach(N, rev, 0)) == N


def exit_radius(N, rates, A):
    """D_A: max over x in A of the least number of positive-rate moves inside A from x to an exit cell of A."""
    A = set(A)
    exits = {x for (x, y), r in rates.items() if r > 0 and x in A and y not in A}
    # BFS backwards from exits inside A
    radj = {}
    for (x, y), r in rates.items():
        if r > 0 and x in A and y in A:
            radj.setdefault(y, []).append(x)
    dist = {x: 0 for x in exits}
    dq = deque(exits)
    while dq:
        y = dq.popleft()
        for x in radj.get(y, []):
            if x not in dist:
                dist[x] = dist[y] + 1
                dq.append(x)
    if set(dist) != A:
        return None
    return max(dist.values()), dist


def entry_radius(N, rates, A):
    """L_A: max over x off A of least number of positive-rate moves from x into A."""
    A = set(A)
    radj = {}
    for (x, y), r in rates.items():
        if r > 0:
            radj.setdefault(y, []).append(x)
    dist = {x: 0 for x in A}
    dq = deque(A)
    while dq:
        y = dq.popleft()
        for x in radj.get(y, []):
            if x not in dist:
                dist[x] = dist[y] + 1
                dq.append(x)
    off = [dist.get(x) for x in range(N) if x not in A]
    if any(v is None for v in off):
        return None
    return max(off), dist
