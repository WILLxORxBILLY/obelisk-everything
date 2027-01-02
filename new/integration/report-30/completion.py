"""Exhaustive independent completion audit, no SAT, solver, RNG or quantum input."""
from pathlib import Path
from itertools import combinations as choose, product, permutations
from collections import Counter
from functools import reduce
from operator import xor
import json
import numpy as np
data=json.loads(Path('data/atlas.json').read_text())
bank=json.loads(Path('data/bank.json').read_text())
E=list(choose(range(5),2));tri=[[E.index(e)for e in choose(t,2)]for t in choose(range(5),3)]
# First principles. For each possible pair of row words, form the 10 integer cofactors
# of the oriented determinant sum. No skew matrix bracket is used here.
X=1-2*((np.arange(1024,dtype=np.int32)[:,None]>>np.arange(10))&1).astype(np.int32)
coeff=np.zeros((1024,1024,10),dtype=np.int16)
for t in tri:
    for i,j,k in permutations(t):
        eps=1-2*(sum(a>b for a,b in choose([i,j,k],2))%2)
        coeff[:,:,k]+=eps*X[:,i,None]*X[None,:,j]
weight=abs(coeff).sum(2)
assert weight.max()==36 and dict(Counter(weight.ravel().tolist()))=={int(x):y for x,y in data['hist'].items()}
assert np.all(coeff[weight==36]!=0)
third=(coeff<0)@(1<<np.arange(10))
def search(p,opts):
    yield p
    for x in opts:yield from search(p+[x],[y for y in opts if y>x and weight[x,y]==36])
cliques=list(search([],range(512)))
census=Counter(map(len,cliques))
assert census=={0:1,1:512,2:960,3:960,4:160}
opt=set()
for p in cliques:
    if len(p)!=4:continue
    for star in permutations(p):
        row=list(star)+[int(third[x,y])for x,y in choose(star,2)]
        assert all(coeff[row[i],row[j]]@X[row[k]]==36 for i,j,k in tri)
        opt.add(sum(v<<(10*i)for i,v in enumerate(row)))
assert len(opt)==3840
# Normalize row signs by a character on the first K5, killing bit 9 of each star row.
def switch(k):
    return sum(1023<<(10*t) for t,(i,j) in enumerate(E) if (k>>i^k>>j)&1)
def transpose(x):return sum(((x>>(10*i+j))&1)<<(10*j+i)for i,j in product(range(10),repeat=2))
left=[switch(2*i) for i in range(16)]
right=[transpose(i) for i in left]
def norm(x):return x^left[sum(((x>>(10*i+9))&1)<<i for i in range(4))]
def canon(x):return min(norm(x^y)for y in right)
reps=sorted({canon(x)for x in opt})
assert len(reps)==240 and {norm(x^y)for x in reps for y in right}==opt
# Independent section via sorting the concatenated increasing-index words.
def eta(x,y):
    a=[i for i in range(8) if x>>i&1]
    b=[i for i in range(8) if y>>i&1]
    return (sum(i==j or (i>j and (bank['J'][j]>>i)&1)for i,j in product(a,b)))%2
V=[i for i in range(1,256) if not bank['Q'][i]]
H=sum(data['grid'],[]);S=sorted(set(V)-set(H))
lines=[(x,y,x^y,eta(x,y))for x,y in choose(V,2)if y<x^y and not bank['Q'][x^y]]
assert len(lines)==1575
gauge=[int(data['gauge'][str(x)]<0)for x in H]
def val(x):return {u:((x>>i)&1)^gauge[i] for i,u in enumerate(H)}
def errors(b):
    return [i for i,(x,y,z,r) in enumerate(lines) if b[x]^b[y]^b[z]!=r]
pairs={z:[(x,y,eta(x,y))for x,y in choose(H,2)if x^y==z]for z in S}
def extend(b):
    costs={z:sum((-1)**(b[x]^b[y]^r)for x,y,r in pairs[z])for z in S}
    assert Counter(map(abs,costs.values()))=={6:5,12:20,18:10}
    return dict(b)|{z:int(c<0)for z,c in costs.items()},costs
slabs=Counter(sum(x in H for x in t[:3]) for t in lines)
sets=set()
for r in reps:
    b,margin=extend(val(r))
    bad=errors(b)
    assert Counter(sum(x in H for x in lines[i][:3])for i in bad)=={0:5,1:40,2:150,3:120}
    sets.add(tuple(i for i in bad if all(x in H for x in lines[i][:3])))
assert len(sets)==240
b,margin=extend({int(g):int(x<0) for g,x in data['bob'].items()})
bad=errors(b)
assert len(bad)==315
# Full and hidden homogeneous ranks by binary elimination.
def rank(A):
    piv={}
    for x in A:
        while x:
            k=x.bit_length()
            if k not in piv:piv[k]=x;break
            x^=piv[k]
    return len(piv)
assert rank(1<<x|1<<y|1<<z for x,y,z,_ in lines if {x,y,z}<=set(H))==92
assert rank(1<<x|1<<y|1<<z for x,y,z,_ in lines)==127
allbest={a^h for a in opt for h in left}
assert len(allbest)==61440
# Erasures under one turn. Verify all overlaps and all deployed full words.
def B(x,y):return bank['Q'][x]^bank['Q'][y]^bank['Q'][x^y]
cover=set();turns={}
for a in range(1,256):
    if not bank['Q'][a]:continue
    m=[x^a if B(a,x)else x for x in H]
    lost=[i for i,x in enumerate(m) if x in S]
    cover.update(m)
    if lost:
        removed=sum(1<<i for i in lost)
        assert len(lost)==16 and len({x&~removed for x in allbest})==61440
        k=min(lost)
        turns[a]=[lost,m[k],H[k]]
    y=sum((b[z]^gauge[i]^(B(a,x)*eta(a,x)))<<i for i,(x,z) in enumerate(zip(H,m)))
    assert y in allbest
assert set(V)==cover and len(turns)==100
print(json.dumps(dict(cliques=census,representatives=[format(t,'025x') for t in reps],candidates=len(allbest),
    layers=slabs,loss=[5,40,150,120],margin=margin,full=b,turns=turns,errors=bad,lines=lines),sort_keys=True,separators=(',',':')))
