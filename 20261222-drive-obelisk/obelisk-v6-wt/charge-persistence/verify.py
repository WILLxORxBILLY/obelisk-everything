"""Exact finite checks, Python 3.9 or newer, standard library."""
from fractions import Fraction as F

def turn(x,q):
    return x ^ q if bin((((x >> 1) & q) ^ ((q >> 1) & x)) & 0x5555).count("1") % 2 else x

def outer(w):
    return {(x,q):a*b for x,a in w.items() for q,b in w.items()}

def act(J):
    return {(turn(x,q),q):p for (x,q),p in J.items()}

def first(J):
    r={}
    for (x,q),p in J.items():
        r[x]=r.get(x,0)+p
    return r

def step(w):
    return first(act(outer(w)))

w={1:F(6,10),2:F(3,10),3:F(1,10)}
assert step(w)=={1:F(42,100),2:F(21,100),3:F(37,100)}
assert act(act(outer(w)))==outer(w)
assert step(step(w))!=w
for n in (1,2,3):
    size=4**n-1
    X=range(1,size+1)
    w={x:F(2*x,size*(size+1)) for x in X}
    for _ in range(4):
        v=step(w)
        assert sum(v.values())==1 and min(v.values())>0
        assert max(v.values())<=max(w.values())
        gap=sum(w[x]*(w[x]-v[x]) for x in X)
        assert 2*gap==sum(w[q]*(w[x]-w[turn(x,q)])**2 for x in X for q in X)
        assert (not gap)==(len(set(w.values()))==1)
        w=v
    print(size, "labels, four updates and spectator identity PASS")
X=range(1,16)
w={x:F(x,120) for x in X}
v=step(w)
p={q:tuple(turn(x,q) for x in X) for q in X}
for mask in range(1,2**15-1):
    H={x for x in X if mask & (1<<(x-1))}
    R={q for q in X if any(p[q][x-1] not in H for x in H)}
    assert R
    r=sum(w[q] for q in R)
    assert sum(v[q] for q in R)>=r*(1-r)
print("All 32766 nontrivial cuts on 15 active labels PASS")
laws=[]
for j in (1,2,3):
    laws.append({x:F(1,4**j-1) if x<4**j else F(0) for x in range(1,64)})
J={pair:sum(a*outer_val for a,outer_val in zip([F(1,2),F(1,4),F(1,4)],values))
   for pair,values in zip(outer(laws[-1]),zip(*(outer(w).values() for w in laws)))}
assert act(J)==J and sum(J.values())==1 and min(J.values())>0
assert step(first(J))!=first(J)
print("Nested three-block law has full support and exact joint invariance. Redrawing changes it. PASS")
