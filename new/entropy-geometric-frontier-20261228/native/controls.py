"""Independent finite checks against the actual .obl output columns produced by replay.py."""
import json
from collections import Counter
from fractions import Fraction as Q
from itertools import product
from math import log2, prod
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError("Assertions required")
W = Path(sys.argv[1])


def columns(name):
    return json.loads((W / (name + ".receipt.json")).read_text())["payload"]["result"]["values"]


def moments(record, answer):
    n = len(record)
    cells = [Counter(x for j, x in zip(record, answer, strict=True) if j == i)
             for i in sorted(set(record))]
    bias = [Q(c[0]-c[1], c.total()) for c in cells]
    w = [Q(c.total(), n) for c in cells]
    d = abs(sum(a*b for a, b in zip(w, bias)))
    u = sum(a*(1-b*b) for a, b in zip(w, bias))
    h = -sum(Q(i,n)*log2(Q(i,c.total())) for c in cells for i in c.values())
    return d, u, h, bias


x = columns("Twins")
for key, want in (("f", Counter({Q(0):7, Q(1):1})),
                  ("near", Counter({Q(0):4, Q(1,2):3, Q(-1,2):1})),
                  ("g", Counter({Q(3,4):1,Q(1,4):4,Q(-1,4):3}))):
    d, u, h, biases = moments(x["x"], x[key])
    assert Counter(biases) == want and (d,u) == (Q(1,8), Q(7,8))
    walsh = [sum((-1)**(b + (i & a).bit_count()) for i,b in enumerate(x[key]))
             for a in range(64)]
    assert set(map(abs,walsh)) == {8}
    print(f"Twins {key}  d={d} U={u} H={h:.12f} free={sum(abs(v)<1 for v in biases)} "
          f"absolute Walsh coefficients=8 throughout")

x = columns("Actors")
assert x["active"] == [0]*4+[1]*4+[0]*8
d,u,h,biases = moments(x["before"], x["after"])
assert (d,u,biases) == (0,Q(7,16),[Q(3,4),Q(-3,4)])
print(f"Actors  d={d} U={u} H={h:.12f} biases=+3/4,-3/4")

x = columns("Crossing294")
assert all(x["context"][j]==j//2 and x["hidden"][j]==j%2 for j in range(588))
assert x["pivotal"] == x["curved"] == [0]*572+[1]*16
d,u,h,biases = moments(x["context"],x["target"])
assert Counter(biases) == {1:269,-1:17,0:8}
assert d == Q(6,7) and u == Q(4,147) and (d*d+u)**2 == Q(64,3)*u
print(f"Crossing294  counts=269/17/8  d={d} U={u} t={d*d+u} t/2={(d*d+u)/2}")

x = columns("Return")
rows = list(zip(*(x[col] for col in ("a","b","c","d","u","v","answer")),strict=True))
assert [row[:6] for row in rows] == list(product((0,1),repeat=6))
for a,b,c,d in product((0,1),repeat=4):
    mean = Q(sum((-1)**row[6] for row in rows if row[:4]==(a,b,c,d)),4)
    A,B,C,D = (1-2*x for x in (a,b,c,d))
    assert mean == Q(1,2)-Q(2*(A*B+C*D)-(A+B)*(C+D),8)

# Two independent record draws, two conditional draws per record, two fair bits.
# Laws run over a new grid, not claimed to be the historical samples.
for i,j in product(range(16),repeat=2):
    w = Q(1+(11*i+5*j)%17,18)
    law = ((w,Q(i,15)),(1-w,Q(j,15)))
    probs = {(a,b): sum(wt*prod((p if v else 1-p) for v in (a,b)) for wt,p in law)
             for a,b in product((0,1),repeat=2)}
    d = sum(wt*(1-2*p) for wt,p in law)
    u = sum(wt*4*p*(1-p) for wt,p in law)
    value = sum((-1)**y * probs[a,b]*probs[c,d2]/4 for a,b,c,d2,_,_,y in rows)
    assert value == (d*d+u)/2
print("Return  all 16 conditional means and 256 exact rational preparations matched")


def marked(p,q):
    a,b = ([sum(v)-t for t in v] for v in (p,q))
    return tuple(2*(a[j]*b[k]-a[k]*b[j]) for j,k in ((1,2),(2,0),(0,1)))


def cell(p):
    a,b,c=p
    return sum(p), sum(p)**2-3*(a*b+b*c+c*a)


def fits(p):
    d,t=cell(p)
    return int(0 < d and d*d <= t <= 1)


x = columns("Reentry")
axes = [(1,0,0),(0,1,0),(0,0,1)]
q = tuple(Q(j,21) for j in (20,5,-4))
assert marked(axes[0],q) == tuple(Q(j,21) for j in (18,2,-2))
for i,label in enumerate("ABC"):
    probe = q[-i:]+q[:-i]
    assert cell(probe) == (1,1)
    cells = [marked(e,probe) for e in axes]
    assert x["ok"+label] == [fits(p) for p in cells]
    print("Seed probe", label, " ".join(f"(d,t)=({d},{t})" for d,t in map(cell,cells)),
          "admissible", x["ok"+label])
forms = [(0,Q(n,8),Q(-n,8)) for n in (0,1,2,4)]
assert x["fits"] == [fits(marked(p,axes[1])) for p in forms]
for n,p in zip((0,1,2,4),forms):
    assert cell(p) == (0,Q(3*n*n,64))
    assert cell(marked(p,axes[1])) == (Q(n,4),Q(n*n,4))
print("Disk n=0,1,2,4   parity",x["parity"],"admissible",x["fits"])
