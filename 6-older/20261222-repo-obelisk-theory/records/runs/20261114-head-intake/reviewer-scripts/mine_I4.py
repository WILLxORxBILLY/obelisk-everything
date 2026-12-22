"""Independent test of I4(a) and I8(a) (starscream, tracker #226 intake). Exact fractions, own code."""
import random
from fractions import Fraction as F
from collections import deque


def rank(rows):
    M = [r[:] for r in rows]
    rk, col = 0, 0
    ncol = len(M[0]) if M else 0
    for col in range(ncol):
        piv = next((i for i in range(rk, len(M)) if M[i][col] != 0), None)
        if piv is None:
            continue
        M[rk], M[piv] = M[piv], M[rk]
        for i in range(len(M)):
            if i != rk and M[i][col] != 0:
                f = M[i][col] / M[rk][col]
                M[i] = [a - f * b for a, b in zip(M[i], M[rk])]
        rk += 1
    return rk


def step(h, Q, n):  # row h times Q ; Q[y][x] rate x->y, diag = -out
    return [sum(h[y] * Q[y][x] for y in range(n)) for x in range(n)]


def krylov_dim(rows, Q, n):
    basis = []
    frontier = list(rows)
    cur = 0
    while frontier:
        h = frontier.pop()
        if rank(basis + [h]) > len(basis):
            basis.append(h)
            frontier.append(step(h, Q, n))
    return len(basis), basis


def dist_to_exit(Q, A, n):
    A = set(A)
    exits = [x for x in A if any(Q[y][x] > 0 for y in range(n) if y not in A)]
    d = {x: 0 for x in exits}
    dq = deque(exits)
    # reverse BFS: x at level d+1 if it moves (positive rate) to y at level d, staying in A
    while dq:
        y = dq.popleft()
        for x in A:
            if x not in d and Q[y][x] > 0:
                d[x] = d[y] + 1
                dq.append(x)
    if len(d) < len(A):
        return None
    return max(d.values())


def irreducible(Q, n):
    for s in range(n):
        seen = {s}; dq = deque([s])
        while dq:
            x = dq.popleft()
            for y in range(n):
                if y not in seen and y != x and Q[y][x] > 0:
                    seen.add(y); dq.append(y)
        if len(seen) < n:
            return False
    return True


rng = random.Random(7)
tested = viol = eq = iffbad = 0
for trial in range(4000):
    nO, nS, nI = rng.randint(1, 4), rng.randint(1, 2), rng.randint(1, 4)
    n = nO + nS + nI
    O = list(range(nO)); S = list(range(nO, nO + nS)); I = list(range(nO + nS, n))
    sec = {x: 'O' for x in O}; sec.update({x: 'S' for x in S}); sec.update({x: 'I' for x in I})
    Q = [[F(0)] * n for _ in range(n)]
    p = rng.choice([0.3, 0.5, 0.8])
    for x in range(n):
        for y in range(n):
            if x != y and {sec[x], sec[y]} != {'O', 'I'} and rng.random() < p:
                Q[y][x] = F(rng.randint(1, 4))
    for x in range(n):
        Q[x][x] = -sum(Q[y][x] for y in range(n) if y != x)
    if not irreducible(Q, n):
        continue
    DO, DI = dist_to_exit(Q, O, n), dist_to_exit(Q, I, n)
    chiO = [F(1) if sec[x] == 'O' else F(0) for x in range(n)]
    chiI = [F(1) if sec[x] == 'I' else F(0) for x in range(n)]
    d, _ = krylov_dim([chiO, chiI], Q, n)
    tested += 1
    if d < DO + DI + 3:
        viol += 1
    # I8(a) criterion
    fs = [chiO]; gs = [chiI]
    for k in range(DO + 2):
        fs.append(step(fs[-1], Q, n))
    for k in range(DI + 2):
        gs.append(step(gs[-1], Q, n))
    base = fs[1:DO + 2] + gs[1:DI + 2]
    r0 = rank(base)
    crit = rank(base + [fs[DO + 2]]) == r0 and rank(base + [gs[DI + 2]]) == r0
    reached = d == DO + DI + 3
    eq += reached
    iffbad += crit != reached
print(f"I4(a)/I8(a) own test: {tested} irreducible random systems; bound violated {viol}; equality {eq}; I8(a) iff mismatches {iffbad}")
