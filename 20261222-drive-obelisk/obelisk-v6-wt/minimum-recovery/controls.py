"""Exact examples and bounded checks. The general proofs are in README.md and Orbit.lean."""
from itertools import permutations, product
from fractions import Fraction as F
from collections import Counter
if not __debug__:
    raise RuntimeError('assertions must be enabled')

def mul(x,z):
    return tuple(x[j] for j in z)

def states(x,z,p):
    o={p}
    while True:
        t=o|{f[q] for f in (x,z) for q in o}
        if o==t:
            return sorted(o)
        o=t

def group_size(x,z,o):
    identity=tuple(o)
    seen={identity}
    stack=[identity]
    while stack:
        w=stack.pop()
        for f in (x,z):
            a=mul(f,w)
            if a not in seen:
                seen.add(a)
                stack.append(a)
    return len(seen)

for n in range(1,7):
    e=tuple(range(n))
    invol=[x for x in permutations(e) if mul(x,x)==e]
    counts=Counter()
    for x,z in product(invol,repeat=2):
        r=mul(x,z)
        s=mul(z,x)
        for p in e:
            yes=r[r[p]]==s[s[p]] and r[r[p]]!=p
            o=states(x,z,p)
            assert yes==(group_size(x,z,o)==8)
            counts[len(o) if yes else 0]+=1
    print('n',n,'pointed cases',sum(counts.values()),'passing by orbit size',dict((k,v) for k,v in counts.items() if k))

def pattern(m,depth):
    # Two reflections along alternating edges of a 2m-cycle, starting at vertex 0.
    x=tuple((j+(-1)**j)%(2*m) for j in range(2*m))
    z=tuple((j-(-1)**j)%(2*m) for j in range(2*m))
    q=[0]
    for i in range(depth):
        q=[0]+[f[j] for f in (x,z) for j in q]
    return [q.index(j) for j in q]
assert pattern(4,3)==pattern(5,3) and pattern(4,4)!=pattern(5,4)
print('8-cycle and 10-cycle give identical endpoint equalities through depth 3 and differ at 4')
for r in [F(1),F(2)]:
    h=F(1,2)
    det=((1-h)**2-r*r)/4
    assert det<0
    print('r',r,'h',h,'det D',det,'admissible',r<=1)
# Rational 3-4-5 direction in the state chart. Compare the same chart with h squared.
r=F(3,4)
h=F(1,2)
assert (1-h)**2<r*r and (1-h*h)**2==r*r
print('Changing h to h squared puts (r,h)=(3/4,1/2) on the new boundary')
