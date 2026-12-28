"""Exact rational checks. Coordinates are integer numerators with denominator 3."""
from fractions import Fraction as F
from itertools import permutations, product
from collections import Counter
from functools import lru_cache

X, Y, Z = (3,0,0), (0,3,0), (0,0,3)
s,n = (2,1,-2),(1,2,2)
def neg(u): return tuple(-x for x in u)
def act(g,u):
    p,sg = g
    return tuple(sg[i]*u[p[i]] for i in range(3))
def det(g):
    (i,j,k),(a,b,c)=g
    return (j-i)*(k-i)*(k-j)*a*b*c//2

G=[g for g in product(permutations(range(3)),product((-1,1), repeat=3)) if det(g)==1]
axes={act(g,X) for g in G}
oblique={act(g,n) for g in G}
P=axes|oblique
assert (len(G),len(axes),len(oblique),len(P))==(24,6,24,30)
assert s in P and all(sum(i*i for i in u)==9 for u in P)

@lru_cache(None)
def direct(model,u,v):
    if u in axes or v in axes:
        # Reading a calibrated axis only uses the chosen signed coordinate.
        a,p=(v,u) if v in axes else (u,v)
        j=next(j for j in range(3) if a[j])
        return F(3+(1 if a[j]>0 else -1)*p[j],6)
    if u==v:return F(1)
    if u==neg(v):return F(0)
    if model==0:return F(1,2)
    agreement=F(sum(x*y>0 for x,y in zip(u,v)),3)
    return (F(1,2)+agreement)/2

def readings(m,u):
    return tuple(direct(m,u,a) for a in (X,Y,Z))
def pooled(m,u,v):
    return tuple(a*(1-b)+(1-a)*b for a,b in zip(readings(m,u),readings(m,v)))

def orbit(u,v):
    return {(act(g,a),act(g,b)) for a,b in ((u,v),(v,u),(neg(u),neg(v)),(neg(v),neg(u))) for g in G}

tally=Counter()
for u,v in product(P,repeat=2):
    assert pooled(0,u,v)==pooled(1,u,v)
    for m in (0,1):
        p=direct(m,u,v)
        assert 0<=p<=1 and (p==1)==(u==v) and (p==0)==(u==neg(v))
        assert direct(m,v,u)==p and direct(m,neg(u),v)==1-p
        assert all(direct(m,act(g,u),act(g,v))==p for g in G)
    if sum(pooled(0,u,v))*2==3:
        forced=(u,neg(v)) in orbit(u,v)
        if forced: assert all(direct(m,u,v)==F(1,2) for m in (0,1))
        tally[forced,direct(0,u,v)!=direct(1,u,v)]+=1

print('30 labels, 900 ordered pairs, 24 rotations, 2 reciprocal tables')
print('All charged rates and pairwise disagreement vectors identical across models')
for (forced,change),k in sorted(tally.items()):
    print('pooled ties:',k,'symmetry forces direct tie:',forced,'two tables disagree:',change)
print('witness',s,n,'in units of 1/3')
print('mismatches',*(str(t) for t in pooled(0,s,n)))
print('pooled rate',sum(pooled(0,s,n))/3)
print('direct rates',direct(0,s,n),direct(1,s,n))
assert (s,neg(n)) not in orbit(s,n)
assert direct(0,s,n)==F(1,2) and direct(1,s,n)==F(7,12)

# A separate check if the entire state is required to be just three biases.
# Here we dispense with reciprocity, while retaining affine tests, calibration,
# all rotations, exact acceptance only at v and rejection only at -v.
def affine(t,u,v):
    k=sum(a*b for a,b in zip(u,v))
    if v in axes: return F(9+k,18)
    j=sum(a*(1 if b>0 else -1) for a,b in zip(u,v))
    return (1+(1-t)*F(k,9)+t*F(j,5))/2
for t in (F(0),F(1,2)):
    for u,v in product(P,repeat=2):
        p=affine(t,u,v)
        assert 0<=p<=1 and (p==1)==(u==v) and (p==0)==(u==neg(v))
        assert affine(t,u,neg(v))==1-p
        if v in axes: assert p==direct(0,u,v)
        assert all(affine(t,act(g,u),act(g,v))==p for g in G)
print('Separate affine models on convex hull, without reciprocity:',affine(0,s,n),affine(F(1,2),s,n))
assert affine(F(1,2),s,n)==F(11,20)
