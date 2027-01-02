"""Small independent examples for the general Lean proofs. Python 3.9+."""
from fractions import Fraction as F
from itertools import combinations, product
from math import comb
from pathlib import Path
from runpy import run_path

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")
root = Path(__file__).resolve().parents[1]
prior = run_path(str(root/"recursion"/"verify.py"))
S, J, E = (prior[name] for name in ("S", "partner","E"))
i, o, e = None, F(0), F(1)
d = S(i,o,e)
frame = (o,i,e,d)
ports = [i]+sorted({F(a,b) for a in range(-8,9) for b in range(1,6)})
assert d == -1
assert tuple(S(i,x,o)!=o for x in frame) == (False,False,True,True)
assert tuple(E(x) for x in frame) == (o,o,i,i)
for x in ports:
    assert (S(i,x,o)!=o) == (x!=i and x!=o)
    assert J(x)!=x and E(x)==S(x,J(x),o)
    for z in frame:
        assert S(i,x,S(i,x,z))==z
        assert S(x,J(x),S(x,J(x),z))==z
    assert S(x,S(i,S(o,x,i),o),e)==(d if x==i else e)
print(f"Reversal, partner and two-valued selector checked on {len(ports)} inputs.")
print("Answers on is, isn't, both, neither: no, no, yes, yes.")

# Check how a *single* fixed exchange can orient any informative test.
# For given u,v the following arrows are enough to connect the sample.
def arrows(u,v):
    for w in ports:
        if w not in (u,v):
            yield w,S(u,v,w)  # swap u and v
            yield u,S(v,w,u)  # keep u and send v to w
            yield v,S(u,w,v)  # keep v and send u to w
    yield u,v
for u,v in [(o,i),(e,d),(o,S(i,e,o))]:
    pairs = set()
    for a,b in arrows(u,v):
        assert a!=b
        pairs.add((S(a,b,u),S(a,b,v)))
    assert all((u,x) in pairs and (x,v) in pairs for x in ports if x not in (u,v))
    assert (v,u) in pairs
    for subset in range(1,15):
        yes = {x for j,x in enumerate(frame) if subset & (1<<j)}
        assert any(x not in yes and y in yes for x,y in pairs)
print("All 14 informative yes/no assignments on the frame admit separation.")

# Only the four original inputs are pooled. Build each small rejection
# set by merging one further value per step. No enumeration of programs.
def reject(U):
    p = U[0]
    values = list(ports)
    for t in U[1:]:
        a = values[ports.index(t)]
        values = [S(a,value,p) for value in values]
    assert tuple(x in U for x in ports) == tuple(value==p for value in values)
    assert len(set(values))==len(ports)-len(U)+1
    return {x for x,value in zip(ports,values) if value==p}
support = [set(u) for j in range(5) for u in combinations(frame,j)]
for k in range(3):
    tests = [reject(u) for j in range(1,k+2) for u in combinations(frame,j)]
    profile = [tuple(bool(A-U) for U in tests) for A in support]
    for x,A in enumerate(support):
        for y,B in enumerate(support):
            assert (profile[x]==profile[y]) == (A==B or min(len(A),len(B))>=k+2)
    n = sum(comb(4,j) for j in range(k+2))+1
    assert len(set(profile))==n
    print(f"Budget {k}: {n} different profiles on the four named inputs, including empty.")

def H(x):
    a,b,s,t = x
    return -s-t,t-s,a+b,a-b

def flip(x):
    a,b,s,t = x
    return -b,a,-t,s

def dot(x,y):
    return sum(a*b for a,b in zip(x,y))

def add(x,y):
    return tuple(a+b for a,b in zip(x,y))

def sub(x,y):
    return tuple(a-b for a,b in zip(x,y))

marks = [tuple(int(j==k) for j in range(4)) for k in range(4)]
z = marks[-1]
def count(x):
    return 2*dot(flip(z),x)**2 + dot(H(flip(z)),x)**2

before = [count(x) for x in marks]
after = [count(add(x,sub(z,marks[0]))) for x in marks]
assert before == [1,1,2,0] and after == [0,0,3,1]
print(f"Prior signed count at neither: {before} before translation and {after} after.")
for a in product(range(-1,2),repeat=4):
    assert count(a)==(a[0]+a[1])**2+2*a[2]**2
    for b in product(range(-1,2),repeat=4):
        assert count(add(a,b))+count(sub(a,b))==count(add(z,H(a)))+count(add(z,H(b)))
print("Checked the original count identity on 6561 signed input pairs.")
