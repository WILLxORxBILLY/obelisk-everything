"""Section 15b.  Step 5 of the reading-I stage forced a distinction that no comparison with an
existing item gives: a record bit, performed or not (the witness, F20).  D1: everything is a query;
F3: a query is a comparison with its anchor, q_a(x) = D(a, x).  So the forced bit is a comparison
with a new anchor W: D(W, x) = 1 exactly for the trace items, with F2 (symmetric, self-silent).
This script adds W, recomputes the meanings (rows of D over the items), and repeats the algorithm.
Start: the charge plane from the witnessed pair (items u, v, and both = u + v) and the trace t of
performing u against v (profile of both before W)."""
import os, sys
from itertools import product
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "rooted"))
import obl_native as O
OUT = os.path.dirname(os.path.abspath(__file__))

def rank2(rows):
    rows = [int("".join(map(str, r)), 2) for r in rows]; r = 0
    for bit in reversed(range(max(len(x) for x in [bin(0)]) if False else 16)):
        piv = next((i for i in range(r, len(rows)) if (rows[i] >> bit) & 1), None)
        if piv is None: continue
        rows[r], rows[piv] = rows[piv], rows[r]
        for i in range(len(rows)):
            if i != r and (rows[i] >> bit) & 1: rows[i] ^= rows[r]
        r += 1
    return r

# before W: items u, v, both, t; D on items (t has the profile of both)
items0 = ["u", "v", "both", "t"]
prof0 = {"u": (1, 0), "v": (0, 1), "both": (1, 1), "t": (1, 1)}
Bp = lambda x, y: (x[0] & y[1]) ^ (x[1] & y[0])
D0 = [[Bp(prof0[a], prof0[b]) for b in items0] for a in items0]
print("before W: comparison rows of u, v, both, t:", D0)
print("  t and both have the same row (same meaning):", D0[2] == D0[3], "; dimension of meanings:", rank2(D0))

# add W: D(W, x) = 1 for trace items (t), 0 otherwise; symmetric; D(W, W) = 0
items = items0 + ["W"]
wit = {"u": 0, "v": 0, "both": 0, "t": 1, "W": 0}
D = [row + [wit[a]] for a, row in zip(items0, D0)] + [[wit[b] for b in items0] + [0]]
print("\nafter W: comparison rows of u, v, both, t, W:", D)
print("  symmetric:", all(D[i][j] == D[j][i] for i in range(5) for j in range(5)),
      "; self-silent:", all(D[i][i] == 0 for i in range(5)))
print("  t and both now differ in meaning (W separates them):", D[2] != D[3])
print("  dimension of meanings:", rank2(D), "(two charge planes: rank 4)")

# the meanings now live in a 4-dimensional nondegenerate space: take u, v, t, W as basis ports
P = ["u", "v", "t", "W"]
G = [[D[items.index(a)][items.index(b)] for b in P] for a in P]
print("  Gram matrix on u, v, t, W:", G, "; nondegenerate (rank 4):", rank2(G) == 4)

# repeat the algorithm: is the quarter turn now possible?  Search three independent connected actors,
# a start and a reading (all as combinations of u, v, t, W) whose reading obeys s(n+2) = not s(n).
def Bv(x, y):
    return sum(((x >> i) & 1) & ((y >> j) & 1) & G[i][j] for i in range(4) for j in range(4)) % 2
T = lambda a, x: x ^ (a if Bv(a, x) else 0)
def indep(a, b, c): return all(v != 0 for v in (a, b, c, a ^ b, a ^ c, b ^ c, a ^ b ^ c))
found = None
for a, b, c in product(range(1, 16), repeat=3):
    if not indep(a, b, c) or Bv(a, b) + Bv(a, c) + Bv(b, c) < 2: continue
    for x in range(1, 16):
        orb = [x]
        for _ in range(7): orb.append(T(a, T(b, T(c, orb[-1]))))
        for l in range(1, 16):
            s = [Bv(l, z) for z in orb]
            if all(s[n + 2] == 1 - s[n] for n in range(6)) and orb[4] == x:
                found = (a, b, c, x, l, s[:4]); break
        if found: break
    if found: break
name = lambda v: "+".join(P[i] for i in range(4) if (v >> i) & 1)
print("\nquarter turn after W: actors", [name(v) for v in found[:3]], "start", name(found[3]),
      "reading", name(found[4]), "readings", found[5])

def expr(v):
    ns = [P[i] for i in range(4) if (v >> i) & 1]
    e = ns[-1]
    for n_ in reversed(ns[:-1]): e = f"other({n_},{e})"
    return e
a, b, c, x, l, _ = found
prog = f"""// Section 15b.  The forced record bit read as a comparison with a new anchor W (D1, F3, F2):
// the trace t now differs in meaning from both, the meanings span two charge planes, and the
// quarter turn appears: three connected actors, a start and a reading obeying s(n+2) = not s(n).
model Grown {{
  port [u,v,t,W]
  compare = {G}
}}
both = other(u,v)
case pair = [t,both]
read by_u = compare(u,pair)
read by_v = compare(v,pair)
read by_W = compare(W,pair)
read which = [0,1]
refute covers([by_u,by_v],which)
prove covers(by_W,which)
a1 = {expr(a)}
a2 = {expr(b)}
a3 = {expr(c)}
x0 = {expr(x)}
l = {expr(l)}
x1 = turn(a1,turn(a2,turn(a3,x0)))
x2 = turn(a1,turn(a2,turn(a3,x1)))
x3 = turn(a1,turn(a2,turn(a3,x2)))
x4 = turn(a1,turn(a2,turn(a3,x3)))
case now_c = [x0,x1,x2,x3]
case next2_c = [x2,x3,x4,x1]
case back_c = [x4]
case start_c = [x0]
read now = compare(l,now_c)
read next2 = compare(l,next2_c)
read one = [1,1,1,1]
prove force(one,1,other(next2,now),1)
read one1 = [1]
prove force(one1,1,other(compare(u,back_c),compare(u,start_c)),0)
prove force(one1,1,other(compare(v,back_c),compare(v,start_c)),0)
prove force(one1,1,other(compare(t,back_c),compare(t,start_c)),0)
prove force(one1,1,other(compare(W,back_c),compare(W,start_c)),0)
"""
prog = prog.replace("compare = " + str(G), "compare = " + str(G).replace(" ", ""))
open(os.path.join(OUT, "Grown.obl"), "w").write(prog)
print("native .obl:", O.run(os.path.join(OUT, "Grown.obl")))
