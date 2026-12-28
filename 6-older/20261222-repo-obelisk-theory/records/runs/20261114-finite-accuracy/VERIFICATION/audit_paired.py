"""Audit of the paired-move results of the second part (I9), by code that shares nothing with that part's.

tracker #226 (third part).  Agent-written 2026-11-14.  Exact rational arithmetic throughout (floats only where
said).  Candidate mathematics about the records' encoding; adopts nothing.

What is audited.
  (1) The eight exact laws of I9 (e) (links and paired moves, the same all along the surface, n = 4..11), read as
      data from ../../20261114-interface-closure/VERIFICATION/paired_depth_examples.py.
  (2) The level laws of I9 (b), n = 3..12, rebuilt here from the formula level = min(d - 1, D - u).

For each law this script checks, literally, every hypothesis of the Lean theorem `interface_lower_bound`
(a law; each half graded by levels 0..D; nothing straight between the halves; a pattern at rest that is positive
everywhere), which gives "at least 2D + 3 numbers"; and it exhibits a closed observation with exactly 2D + 3
numbers that contains the two sector masses, which gives "at most".  For the laws of (1) it also checks the
mechanism on the chain of depths of one half by itself, and that the rates that are zero in them are exactly the
ones such a law cannot have: a total from a layer by a change of depth can be positive only if every cell of the
layer has a move that makes that change, and moves straight across are excluded by hypothesis.

The splits of the depth totals among the moves are deterministic here (equal shares), not the random shares of the
second part.

Run:  python -B audit_paired.py
"""
import importlib.util
import os
import sys
from fractions import Fraction as F

HERE = os.path.dirname(os.path.abspath(__file__))
EX_PATH = os.path.join(HERE, '..', '..', '20261114-interface-closure', 'VERIFICATION', 'paired_depth_examples.py')

KING = [(1, 0), (-1, 0), (0, 1), (0, -1), (1, 1), (-1, -1), (1, -1), (-1, 1)]


# ---- own exact linear algebra -------------------------------------------------------------------------------

def echelon(rows):
    """Reduced row echelon form by exact elimination.  Returns (rows, pivot columns)."""
    M = [r[:] for r in rows if any(r)]
    piv = []
    r = 0
    ncols = len(rows[0]) if rows else 0
    for c in range(ncols):
        k = next((i for i in range(r, len(M)) if M[i][c] != 0), None)
        if k is None:
            continue
        M[r], M[k] = M[k], M[r]
        lead = M[r][c]
        M[r] = [v / lead for v in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c] != 0:
                f = M[i][c]
                M[i] = [a - f * b for a, b in zip(M[i], M[r])]
        piv.append(c)
        r += 1
        if r == len(M):
            break
    return M[:r], piv


def row_times(h, Q):
    n = len(Q)
    return [sum(h[y] * Q[y][x] for y in range(n) if h[y] != 0 and Q[y][x] != 0) for x in range(n)]


def closure(readings, Q):
    """The readings and their successive rates of change, until nothing new appears (exact)."""
    basis, _ = echelon(readings)
    while True:
        bigger, _ = echelon(basis + [row_times(h, Q) for h in basis])
        if len(bigger) == len(basis):
            return basis
        basis = bigger


def in_span(h, basis):
    return len(echelon(basis + [h])[0]) == len(basis)


def stationary(Q):
    """The pattern at rest with total 1, exactly: solve Q p = 0, sum p = 1.  None if it is not unique."""
    n = len(Q)
    rows = [Q[y][:] + [F(0)] for y in range(n)] + [[F(1)] * n + [F(1)]]
    R, piv = echelon(rows)
    if piv != list(range(n)):
        return None
    return [R[i][n] for i in range(n)]


# ---- the board ------------------------------------------------------------------------------------------------

def cells(n):
    return [(i, j) for i in range(n) for j in range(n)]


def side(x):
    return 'O' if x[0] > x[1] else ('I' if x[0] < x[1] else 'S')


def neighbours(n, x):
    return [(x[0] + a, x[1] + b) for a, b in KING if 0 <= x[0] + a < n and 0 <= x[1] + b < n]


def generator(n, rate):
    C = cells(n)
    idx = {x: t for t, x in enumerate(C)}
    Q = [[F(0)] * len(C) for _ in C]
    for (x, y), r in rate.items():
        if r:
            Q[idx[y]][idx[x]] += r
            Q[idx[x]][idx[x]] -= r
    return Q


def strongly_connected(Q):
    n = len(Q)
    out = [[y for y in range(n) if y != x and Q[y][x] != 0] for x in range(n)]
    inn = [[x for x in range(n) if x != y and Q[y][x] != 0] for y in range(n)]

    def all_from(g):
        seen, stack = {0}, [0]
        while stack:
            a = stack.pop()
            for b in g[a]:
                if b not in seen:
                    seen.add(b)
                    stack.append(b)
        return len(seen) == n
    return all_from(out) and all_from(inn)


def levels_by_distance(n, Q, half):
    """For each cell of the half: the least number of moves of positive rate, staying in the half, to a cell of the
    half that has a move of positive rate out of it.  None if some cell has no such route."""
    C = cells(n)
    members = [t for t, x in enumerate(C) if side(x) == half]
    inside = set(members)
    lev = {t: 0 for t in members if any(Q[y][t] != 0 for y in range(len(C)) if y not in inside)}
    frontier = list(lev)
    k = 0
    while frontier:
        k += 1
        nxt = []
        for t in members:
            if t not in lev and any(Q[y][t] != 0 for y in frontier):
                lev[t] = k
                nxt.append(t)
        frontier = nxt
    return lev if len(lev) == len(members) else None


def lean_hypotheses(n, Q, D):
    """Every hypothesis of `interface_lower_bound`, checked literally with a = b = D."""
    C = cells(n)
    N = len(C)
    out = {}
    out['law: rates off the diagonal not negative'] = all(Q[y][x] >= 0 for x in range(N) for y in range(N) if x != y)
    out['law: every column sums to zero'] = all(sum(Q[y][x] for y in range(N)) == 0 for x in range(N))
    O = {t for t, x in enumerate(C) if side(x) == 'O'}
    I = {t for t, x in enumerate(C) if side(x) == 'I'}
    out['nothing straight between the halves'] = all(Q[y][x] == 0 and Q[x][y] == 0 for x in O for y in I)
    for name, half, members in (('outside', 'O', O), ('inside', 'I', I)):
        lev = levels_by_distance(n, Q, half)
        ok = lev is not None
        if ok:
            exit_ok = all(any(Q[y][x] > 0 for y in range(N) if y not in members) for x in members if lev[x] == 0)
            inside_ok = all(y in members and lev[x] <= lev[y] + 1
                            for x in members if lev[x] > 0 for y in range(N) if y != x and Q[y][x] > 0)
            down_ok = all(any(y in members and lev[y] + 1 == lev[x] and Q[y][x] > 0 for y in range(N))
                          for x in members if lev[x] > 0)
            occur = sorted(set(lev.values())) == list(range(D + 1))
            ok = exit_ok and inside_ok and down_ok and occur
        out[f'{name}: graded by levels 0..{D} (exit, inside, down, all levels occur)'] = ok
    return out


def audit_law(n, rate, label):
    D = (n - 2) // 2
    C = cells(n)
    Q = generator(n, rate)
    hyp = lean_hypotheses(n, Q, D)
    links_positive = all(rate.get((x, y), 0) > 0 for x in C for y in neighbours(n, x) if abs(y[0] - x[0]) + abs(y[1] - x[1]) == 1)
    connected = strongly_connected(Q)
    if n <= 6:
        p = stationary(Q)
        rest = p is not None and all(v > 0 for v in p)
        rest_how = "exact"
    else:
        import numpy as np
        A = np.array([[float(v) for v in row] for row in Q])
        w, V = np.linalg.eig(A)
        k = int(np.argmin(np.abs(w)))
        p = np.real(V[:, k])
        p = p / p.sum()
        rest = bool(abs(w[k]) < 1e-9 and p.min() > 0 and np.abs(A @ p).max() < 1e-9)
        rest_how = "floats"
    chi_o = [F(1) if side(x) == 'O' else F(0) for x in C]
    chi_i = [F(1) if side(x) == 'I' else F(0) for x in C]
    K = closure([chi_o, chi_i], Q)
    closed = all(in_span(row_times(h, Q), K) for h in K) and in_span(chi_o, K) and in_span(chi_i, K)
    ok = all(hyp.values()) and connected and rest and closed and len(K) == 2 * D + 3
    print(f"  [{'ok' if ok else 'FAIL'}] {label}: every hypothesis of the Lean theorem holds with levels 0..{D} on each half "
          f"(so at least {2 * D + 3} numbers); every cell reaches every other; the pattern at rest is positive ({rest_how}); "
          f"a closed observation with exactly {len(K)} numbers contains both masses (so at most {len(K)}).  "
          f"Cells {n * n}, 2n-1 = {2 * n - 1}" + ("" if links_positive is None else f"; every link positive: {links_positive}"))
    if not ok:
        for k, v in hyp.items():
            if not v:
                print("       failed:", k)
    return ok, links_positive


# ---- (1) the laws the same all along the surface ----------------------------------------------------------------

def load_examples():
    spec = importlib.util.spec_from_file_location('paired_depth_examples', EX_PATH)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod.EXAMPLES


def depth_law(n, ex):
    """Every cell of depth m sends the stated total to depth m + dm, in equal shares among its moves that do so;
    moves along a diagonal get rate 1."""
    tot = {}
    for half, sign in (('O', 1), ('I', -1)):
        for key, val in ex[half].items():
            m = int(key[1:])
            tot[(sign * m, sign * {'u': 1, 'd': -1, 'c': -2}[key[0]])] = F(val)
    tot[(0, 1)], tot[(0, -1)] = F(ex['S'][0]), F(ex['S'][1])
    rate = {}
    for x in cells(n):
        by = {}
        for y in neighbours(n, x):
            by.setdefault((y[0] - y[1]) - (x[0] - x[1]), []).append(y)
        for dm, ys in by.items():
            if dm == 0:
                for y in ys:
                    rate[(x, y)] = F(1)
            else:
                t = tot.get((x[0] - x[1], dm), F(0))
                for y in ys:
                    rate[(x, y)] = t / len(ys)
    return rate, tot


def half_chain_order(ex_half, N):
    """The chain on the depths 1..N of one half by itself (amounts that leave are lost): the number of independent
    readings among the total amount and its successive rates of change."""
    u = {int(k[1:]): F(v) for k, v in ex_half.items() if k[0] == 'u'}
    d = {int(k[1:]): F(v) for k, v in ex_half.items() if k[0] == 'd'}
    c = {int(k[1:]): F(v) for k, v in ex_half.items() if k[0] == 'c'}
    W = [[F(0)] * N for _ in range(N)]
    for m in range(1, N + 1):
        out = d[m] + u.get(m, F(0)) + c.get(m, F(0))
        W[m - 1][m - 1] = -out
        if m < N:
            W[m][m - 1] = u[m]
        if m >= 2:
            W[m - 2][m - 1] = d[m]
        if m >= 3:
            W[m - 3][m - 1] = c[m]
    positive = all(v > 0 for v in list(u.values()) + list(d.values()) + list(c.values()))
    return len(closure([[F(1)] * N], W)), positive, sorted(u) == list(range(1, N)) and sorted(d) == list(range(1, N + 1)) \
        and sorted(c) == list(range(2, N + 1))


def usable_totals(n, tot):
    """For a law the same all along the surface, a total (from depth m, changing the depth by dm) can be positive only
    if every cell of the layer has a move that changes the depth by dm.  Returns (every such total that is not
    straight across is positive in `tot`, every other total is zero in `tot`, how many of each)."""
    C = cells(n)
    positive, zero, usable, forced = True, True, 0, 0
    for m in range(-(n - 1), n):
        layer = [x for x in C if x[0] - x[1] == m]
        for dm in (-2, -1, 1, 2):
            everywhere = all(any((y[0] - y[1]) - m == dm for y in neighbours(n, x)) for x in layer)
            across = (m > 0 > m + dm) or (m < 0 < m + dm)
            t = tot.get((m, dm), F(0))
            if everywhere and not across:
                usable += 1
                positive &= t > 0
            else:
                forced += 1
                zero &= t == 0
    return positive, zero, usable, forced


# ---- (2) the level laws ------------------------------------------------------------------------------------------

def level(n, x):
    i, j = x if x[0] > x[1] else (x[1], x[0])
    return min(i - j - 1, (n - 2) // 2 - min(j, n - 1 - i))


def level_law(n):
    """Every cell sends total 1 + (level)/4 one level up, 2 one level down (level 0: onto the surface row), each
    surface cell 1/2 to the outside's level 0 and 3/2 to the inside's, in equal shares; the inside's totals are
    doubled; moves inside a group get rate 1."""
    def group(x):
        return 'S' if side(x) == 'S' else (side(x), level(n, x))

    def joined(a, b):
        if a == 'S':
            return b != 'S' and b[1] == 0
        if b == 'S':
            return a[1] == 0
        return a[0] == b[0] and abs(a[1] - b[1]) == 1

    def total(a, b):
        if a == 'S':
            return F(1, 2) if b[0] == 'O' else F(3, 2)
        base = F(2) if (b == 'S' or b[1] < a[1]) else 1 + F(a[1], 4)
        return base * (2 if a[0] == 'I' else 1)
    rate = {}
    for x in cells(n):
        by = {}
        for y in neighbours(n, x):
            by.setdefault(group(y), []).append(y)
        for g, ys in by.items():
            if g == group(x):
                for y in ys:
                    rate[(x, y)] = F(1)
            elif joined(group(x), g):
                for y in ys:
                    rate[(x, y)] = total(group(x), g) / len(ys)
    return rate


def farthest_with_every_move(n):
    """With every link and every paired move allowed and nothing straight across: the largest, over the cells of the
    outside, of the least number of moves, staying on the outside, to a cell with a move onto the surface row."""
    out = [x for x in cells(n) if side(x) == 'O']
    dist = {x: 0 for x in out if any(side(y) == 'S' for y in neighbours(n, x))}
    frontier = list(dist)
    while frontier:
        nxt = []
        for x in frontier:
            for y in neighbours(n, x):
                if side(y) == 'O' and y not in dist:
                    dist[y] = dist[x] + 1
                    nxt.append(y)
        frontier = nxt
    return max(dist.values()) if len(dist) == len(out) else None


def main():
    good = True
    print("(0) the step from the Lean theorem to every law of links and paired moves")
    far = {n: farthest_with_every_move(n) for n in range(3, 41)}
    ok = all(far[n] == (n - 2) // 2 for n in far)
    print(f"  [{'ok' if ok else 'FAIL'}] n=3..40: with every link and paired move allowed and nothing straight across, the farthest "
          f"cell of a half is exactly D = floor((n-2)/2) moves from a cell that can leave it; a law with fewer moves can "
          f"only make that longer, so D_O >= D and D_I >= D for every such law")
    good &= ok
    print("(1) the eight laws the same all along the surface (I9 (e)), rebuilt with equal shares")
    examples = load_examples()
    for n in sorted(examples):
        ex = examples[n]
        N = n - 1
        D = (n - 2) // 2
        rate, tot = depth_law(n, ex)
        ok, links = audit_law(n, rate, f"n={n}")
        good &= ok and bool(links)
        C = cells(n)
        same = True
        for m in range(-(n - 1), n):
            layer = [x for x in C if x[0] - x[1] == m]
            for dm in (-2, -1, 1, 2):
                sums = {sum(rate.get((x, y), F(0)) for y in neighbours(n, x) if (y[0] - y[1]) - m == dm) for x in layer}
                same &= len(sums) == 1
        orders = [half_chain_order(ex[h], N) for h in 'OI']
        halves = all(o[0] == (N + 1) // 2 and o[1] and o[2] for o in orders)
        differ = ex['O'] != ex['I']
        print(f"  [{'ok' if same and halves and differ else 'FAIL'}] n={n}: the totals are the same along every layer; on each half by "
              f"itself the total amount and its rates of change span {orders[0][0]} and {orders[1][0]} readings = ceil(N/2) = "
              f"{(N + 1) // 2} = D+1 (of N = {N} depths), with every rate of the chain positive; the two halves have different rates")
        good &= same and halves and differ
        pos, zero, usable, forced = usable_totals(n, tot)
        print(f"  [{'ok' if pos and zero else 'FAIL'}] n={n}: of the {usable + forced} totals (a layer, a change of depth by one or two), "
              f"the {usable} that such a law can have without a move straight across are all positive, and the {forced} "
              f"others are zero")
        good &= pos and zero
    print("(2) the level laws (I9 (b)), rebuilt from the formula")
    for n in range(3, 13):
        ok, _ = audit_law(n, level_law(n), f"n={n}")
        good &= ok
    print("(3) the test can fail")
    n = 6
    rate = level_law(n)
    x = (3, 1)
    y = next(y for y in neighbours(n, x) if rate.get((x, y), 0) and level(n, y) != level(n, x))
    rate[(x, y)] += F(1, 5)
    Q = generator(n, rate)
    C = cells(n)
    K = closure([[F(1) if side(c) == 'O' else F(0) for c in C], [F(1) if side(c) == 'I' else F(0) for c in C]], Q)
    caught = len(K) > 2 * ((n - 2) // 2) + 3
    print(f"  [{'caught' if caught else 'MISSED'}] a level law with one rate changed needs more than 2D+3 numbers ({len(K)})")
    good &= caught
    n = 5
    ex = examples[n]
    changed = {'O': dict(ex['O']), 'I': ex['I'], 'S': ex['S']}
    changed['O']['d3'] = str(F(ex['O']['d3']) * F(6, 5))
    rate, _ = depth_law(n, changed)
    Q = generator(n, rate)
    C = cells(n)
    K = closure([[F(1) if side(c) == 'O' else F(0) for c in C], [F(1) if side(c) == 'I' else F(0) for c in C]], Q)
    caught = len(K) > 2 * ((n - 2) // 2) + 3
    print(f"  [{'caught' if caught else 'MISSED'}] the law of (1) at n=5 with one total changed by a fifth needs more than 2D+3 "
          f"numbers ({len(K)}; 2n-1 = {2 * n - 1})")
    good &= caught
    print("audit_paired:", "ALL PASS" if good else "FAILED")
    return 0 if good else 1


if __name__ == '__main__':
    sys.exit(main())
