"""Small, streamed exact checks for the proofs. No third-party packages."""
from fractions import Fraction as Q
from itertools import product
from pathlib import Path
from runpy import run_path

if not __debug__:
    raise RuntimeError("Assertions must be enabled.")
root = Path(__file__).resolve().parents[1]
S = run_path(str(root/"recursion"/"verify.py"))["S"]
i, o, e = None, Q(0), Q(1)
d = S(i,o,e)
assert d == -1
# Each instruction is a fixed anchor, a retained source and the updated target.
steps = [(o,0,2),(i,2,3),(o,3,4),(o,0,4),(e,4,1),
         (o,0,4),(o,3,4),(i,2,3),(i,2,1),(o,0,2)]

def run(v, gates=steps):
    values=list(v)
    for a,r,t in gates:
        assert r!=t
        values[t]=S(a,values[r],values[t])
    return tuple(values)

def test(v):
    a,b,*_=v
    return a!=i and b!=o

ports = [i]+sorted({Q(n,k) for n in range(-8,9) for k in range(1,6)})
for x in ports:
    start=(x,o,i,o,e)
    result=(x,x,i,o,e)
    assert run(start)==result and run(result)==start
    for z in (i,o,e,d):
        orig=(x,z,i,o,e)
        assert run(run(orig))==orig
for v in product((i,o,e,d),repeat=5):
    assert run(run(v),reversed(steps))==v
print(f"Checked {len(ports)} port inputs, four initial target values, and 1024 arbitrary register states.")
results = tuple(test(run((x,o,i,o,e))) for x in (o,i,e,d))
assert results==(False,False,True,True)
print("Crossed event on the copied ports in order is, isn't, both, neither:",results)

def H(v):
    a,b,s,t=v
    return -s-t,t-s,a+b,a-b

def add(x,y):
    return tuple(a+b for a,b in zip(x,y))

def sub(x,y):
    return tuple(a-b for a,b in zip(x,y))

def hit(k,x):
    return x[k]!=0 or H(x)[k]!=0

# Verify the literal formulas of the signed record layer have stayed aligned.
for f in ("Copies.lean","Names.lean"):
    old=(root/"reduction"/f).read_text().splitlines()
    now=(root/"duplication"/"Names.lean").read_text().splitlines()
    defs = ["def H ("] if f=="Copies.lean" else ["def "+x+"Mark " for x in ("is","isnt","both","neither")]
    for prefix in defs:
        assert next(s for s in old if s.startswith(prefix)) == next(s for s in now if s.startswith(prefix))

marks=tuple(tuple(int(j==k) for j in range(4)) for k in range(4))
for idx,z in enumerate(marks):
    k=idx^1
    answers=tuple(hit(k,x) for x in marks)
    assert answers==tuple(j!=idx for j in range(4))
    assert (answers[0] or answers[1])==(answers[2] or answers[3])
    for a in product(range(-1,2),repeat=4):
        for b in product(range(-1,2),repeat=4):
            assert (hit(k,add(a,b)) or hit(k,sub(a,b))) == (hit(k,add(z,H(a))) or hit(k,add(z,H(b))))
print("All four nonconstant one-exclusion patterns verified against 26244 exact signed-record exchanges.")
print("Original signed mark and H definitions match the local replay.")
