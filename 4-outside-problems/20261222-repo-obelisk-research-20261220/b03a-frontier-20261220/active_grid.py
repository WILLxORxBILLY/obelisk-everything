"""Stress-test Five.md against repeated indexed rows and forced zero coordinates."""
from collections import Counter, defaultdict
from itertools import combinations, product

def mask(S):
    return sum(1<<j for j in S)

def rank(ws):
    basis={}
    for x in ws:
        while x:
            j=x.bit_length()
            if j not in basis:
                basis[j]=x
                break
            x ^= basis[j]
    return len(basis)

# Add the tied inactive-column gadget symmetrically at all chamber sites.
V=range(1,8)
planes=sorted({tuple(sorted((a,b,a^b))) for a,b in combinations(V,2)})
flags=[(a,p) for p in planes for a in p]
sites=[(a,p,i) for i in (0,1) for a,p in flags]+[(a,(),2) for a in V]
B=[{sites.index((a,p,0)),sites.index((a,p,1))} for a,p in flags]
B+=[{sites.index((a,p,0)) for a in p} for p in planes]
B+=[{sites.index((a,p,1)),sites.index((a,(),2))} for a,p in flags]
labels=[x[0] for x in sites]
for i in range(42):
    q=len(labels)
    t,h,p=q+1,q+2,q+3
    labels.extend([labels[i]]*3+[0])
    B.extend([{i,h},{h,q},{h,t},{q,t,p},{q,t,p}])
B.append(set())
J={i for i,l in enumerate(labels) if l}
inactive=set(range(len(labels)))-J
synd=[mask(j for j,b in enumerate(B) if q in b) for q in range(len(labels))]
assert max(map(len,B))==max(map(int.bit_count,synd))==3
assert len(labels)-rank(map(mask,B))==3
assert all(not __import__('functools').reduce(int.__xor__,(labels[i] for i in b),0) for b in B)
assert len(set(Counter(labels[q] for q in J).values()))==1
# Three layers with two independent pair generators per site.
# Enumerate all active pair choices. Four or more inactive horizontal
# entries exceed the cost of every available one-edge witness.
pairs=list(combinations(range(3),2))
def vertical(q,ij):
    i,j=ij
    return (synd[q] if 0 in ij else 0,synd[q] if 2 in ij else 0)
def ones(x):
    while x:
        b=x&-x
        yield b.bit_length()-1
        x^=b
N=defaultdict(set)
ties=0
for q in sorted(J):
    candidates=[]
    for ij in pairs:
        x,y=vertical(q,ij)
        candidates.append((x.bit_count()+y.bit_count(),x,y,()))
        for p,ab in product(inactive,pairs):
            a,b=vertical(p,ab)
            candidates.append((2+(x^a).bit_count()+(y^b).bit_count(),x^a,y^b,tuple((s,p) for s in ab)))
    best=min(v[0] for v in candidates)
    assert best==synd[q].bit_count()
    for cost,x,y,extra in candidates:
        if cost!=best:continue
        ties+=int(bool(extra))
        for e,row in enumerate((x,y)):
            for j in ones(row):N['v',e,j].add(q)
        for s,p in extra:N['h',s,p].add(q)
rec={frozenset(v) for v in N.values() if len(v)>1}
actual={frozenset(b & J) for b in B if b & J}
assert rec==actual and ties>0
print('active',len(J),'inactive',len(inactive),'B indices',len(B),'tied minimizers using inactive positions',ties)
print('recovered rows',len(rec),'physical qubits',3*len(labels)+2*len(B),'k',3,'dX',4*len(J)//7,'dZ',3)
