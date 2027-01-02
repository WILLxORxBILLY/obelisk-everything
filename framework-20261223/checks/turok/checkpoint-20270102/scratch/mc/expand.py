"""Upper bound on the products of a comparing by the turn identity B(T(s,t), q) = B(t, q) + B(s,t) B(s,q).
G(a, b) for nodes a, b is expanded by opening a turn on either side (B is symmetric); each product L * R whose two factors
are both non-constant (as functions of x) costs one AND; a product is shared when the same (turn, partner) pair recurs.
Choices of which side to open are drawn at random many times; the least number of distinct products is kept.
The circuit is then built and checked on every x.  Usage: expand.py [TRIES]"""
import json, ast, random, sys
from functools import lru_cache
m = 4; LO = int("01" * m, 2)
def Bf(u, v): return bin(u & (((v & LO) << 1) | ((v >> 1) & LO))).count("1") & 1
def T(s, t): return t ^ (s if Bf(s, t) else 0)
def ev(tr, x):
    if tr == "x": return x
    if isinstance(tr, int): return tr
    return T(ev(tr[0], x), ev(tr[1], x))
L = json.load(open('circuits.json')); TRIES = int(sys.argv[1]) if len(sys.argv) > 1 else 300
res = []
for c in L:
    P, Q = ast.literal_eval(c['P']), ast.literal_eval(c['Q']); turns = int(c['turns'])
    tab = {}
    def table(a, b):
        k = (repr(a), repr(b))
        if k not in tab: tab[k] = tuple(Bf(ev(a, x), ev(b, x)) for x in range(256))
        return tab[k]
    const = lambda a, b: len(set(table(a, b))) == 1
    best = None
    for trial in range(TRIES):
        rng = random.Random(trial); prods = set(); memo = {}
        def need(a, b):                     # returns nothing; adds product keys needed to compute G(a, b)
            k = (repr(a), repr(b))
            if k in memo: return
            memo[k] = 1
            if const(a, b): return
            opts = [s for s in (0, 1) if isinstance((a, b)[s], tuple)]
            if not opts: return           # leaves: G is an answer or constant: no product
            side = rng.choice(opts) if trial else opts[0]
            n, q = (a, b) if side == 0 else (b, a)
            s, t = n
            need(t, q)                      # G(n,q) = G(t,q) + G(s,t) G(s,q)
            if not const(s, t) and not const(s, q):
                key = tuple(sorted([(repr(s), repr(t)), (repr(s), repr(q))]))
                prods.add(key); need(s, t); need(s, q)
            elif not const(s, t) and const(s, q) and table(s, q)[0] == 1: need(s, t)
            elif const(s, t) and table(s, t)[0] == 1 and not const(s, q): need(s, q)
        need(P, Q)
        if best is None or len(prods) < best: best = len(prods)
    res.append((c['seed'], c['n'], turns, c['uses'], best, 'OPEN' if not c['circuit'] else len(c['circuit'])))
over = [r for r in res if r[4] > r[2]]
print('comparings', len(res), '; expansion bound <= turns in', sum(1 for r in res if r[4] <= r[2]), '; above turns in', len(over))
for r in res:
    if r[5] == 'OPEN' or r[4] > r[2]: print('  seed', r[0], 'n', r[1], 'turns', r[2], 'uses', r[3], 'expansion products', r[4], 'stored', r[5])
