"""Check the turn identity B(T(s,t), q) = B(t, q) + B(s,t) B(s,q) on the 120 stored comparings (every node pair, every x),
and count, for each comparing, the products of the plain recursion (one AND per distinct (turn, partner) pair reached)."""
import json, itertools, ast
m = 4; LO = int("01" * m, 2)
def B(u, v): return bin(u & (((v & LO) << 1) | ((v >> 1) & LO))).count("1") & 1
def T(s, t): return t ^ (s if B(s, t) else 0)
def ev(tr, x):
    if tr == "x": return x
    if isinstance(tr, int): return tr
    return T(ev(tr[0], x), ev(tr[1], x))
def nodes(tr, out):
    if isinstance(tr, tuple): nodes(tr[0], out); nodes(tr[1], out)
    out.append(tr); return out
L = json.load(open('circuits.json')); bad = 0
for c in L:
    P, Q = ast.literal_eval(c['P']), ast.literal_eval(c['Q'])
    ns = nodes(P, []) + nodes(Q, [])
    for x in range(256):
        for n in ns:
            if not isinstance(n, tuple): continue
            s, t = n
            for q in ns:
                if B(ev(n, x), ev(q, x)) != B(ev(t, x), ev(q, x)) ^ (B(ev(s, x), ev(t, x)) & B(ev(s, x), ev(q, x))): bad += 1
print('comparings', len(L), 'identity failures', bad)
