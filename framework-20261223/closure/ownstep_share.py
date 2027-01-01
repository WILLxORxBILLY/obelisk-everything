#!/usr/bin/env python3
"""Does Lincoln's rule (d), each thing in its own step, fix the experienced share? (framework session, Jan 1, 2027)
Bare frame: one x (kind 1) and one y (kind 2); kind 3 = x + y. The own-step test is the one of checks/lincoln/dry.py:
u may act with v when u has already acted, as first, with every w less deep than v that is other to u (whether w is there
or not), and v likewise with every w less deep than u. Acts are allowed while their makers are at most CAP deep.
An adversary picks, among the acts the rule allows at each moment, one that pushes the share of kind 3 up ('up') or
down ('down'). Every act it picks is legal; the greedy swing is a lower bound on the true one.
Printed: the share of kind 3 among all things there, highest and lowest over the last three quarters of each run, and
at the end; and, for comparison, the range "in step" allows for the last round (closure/experienced.py)."""
import sys
from fractions import Fraction as F
K = {1: 1, 2: 2}; D = {1: 0, 2: 0}; ALL = [[1, 2]]
for d in range(1, 4):
    T = [t for l in ALL for t in l]; new = [(u, v) for u in T for v in T if K[u] != K[v] and max(D[u], D[v]) == d - 1]
    for t in new: K[t] = K[t[0]] ^ K[t[1]]; D[t] = d
    ALL.append(new)
def need(u, b):   # how many w less deep than b are other to u (whether there or not)
    return sum(1 for l in ALL[:b] for w in l if K[w] != K[u])
NEED = {}
def run(way, CAP):
    Kl, Dl = dict(K), dict(D)
    done = set(); there = [1, 2]; have = {1: [0] * 5, 2: [0] * 5}; n3 = 0; hist = []
    legal = set()
    def nd(u, b):
        key = (Kl[u], b)
        if key not in NEED: NEED[key] = sum(1 for l in ALL[:b] for w in l if Kl[w] != Kl[u])
        return NEED[key]
    def ok(u, v):
        return have[u][Dl[v]] == nd(u, Dl[v]) and have[v][Dl[u]] == nd(v, Dl[u])
    def check(u, v):
        if Kl[u] != Kl[v] and Dl[u] <= CAP and Dl[v] <= CAP and (u, v) not in done and ok(u, v): legal.add((u, v))
        else: legal.discard((u, v))
    check(1, 2); check(2, 1)
    while legal:
        want = [a for a in legal if (Kl[a[0]] ^ Kl[a[1]] == 3) == (way == 'up')]
        a = min(want or legal, key=lambda t: (Dl[t[0]] + Dl[t[1]], str(t)))
        u, w = a; legal.discard(a); done.add(a)
        Kl[a] = Kl[u] ^ Kl[w]; Dl[a] = 1 + max(Dl[u], Dl[w]); there.append(a); have[a] = [0] * 5
        for b in range(Dl[w] + 1, 5): have[u][b] += 1
        n3 += Kl[a] == 3; hist.append(F(n3, len(there)))
        for x in there:
            check(u, x); check(x, u); check(a, x); check(x, a)
    return hist, len(there)
CAP = int(sys.argv[1]) if len(sys.argv) > 1 else 3
out = [f'makers at most {CAP} deep']
ends = set()
for way in ('up', 'down'):
    h, n = run(way, CAP)
    late = h[len(h) // 4:]
    ends.add((n, h[-1]))
    out.append(f'{way:>4}: {n} things at the end; share of kind 3 over the last three quarters from {float(min(late)):.4f} to {float(max(late)):.4f}; at the end {float(h[-1]):.4f}')
assert len(ends) == 1, ends
out.append('Both runs end with the same things, so the completed share is one number; the experienced share on the way is not.')
print('\n'.join(out))
