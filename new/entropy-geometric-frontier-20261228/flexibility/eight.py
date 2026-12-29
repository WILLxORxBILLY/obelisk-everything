"""All 105 perfect matchings from the star. Sharp support tests through 19."""
import runpy
from pathlib import Path
from itertools import combinations,product
from fractions import Fraction as F
from collections import Counter
if not __debug__:raise RuntimeError('Enable assertions')
r=runpy.run_path(str(Path(__file__).resolve().parent/'tests.py'))
data,B,output,rank=map(r.get,['data','B','output','rank'])
V,Y,graph,mix,dot,audit=map(data.get,['V','Y','graph','mix','dot','audit'])
def linear(a,b,c,s):
    return dot(s,2*a+4*b)^(dot(s,a+4*c)<<1)^(dot(s,b+2*c)<<2)
def through_zero():
    for a,b,c in product(range(2),repeat=3):
        yield graph(tuple(Y[s]^linear(a,b,c,s) for s in V))
graphs=list(through_zero())
print('Signs on the last three positions')
for i,g in enumerate(graphs):
    assert audit(g)[0]==1
    print(i,*(int(x) for x in audit(g)[1:]))
edge={}
for s,t in product(V,repeat=2):
    if dot(s,t):
        i,j=[i for i,g in enumerate(graphs) if g[s,t]]
        edge[i,j]=(s,t)
assert len(edge)==28
match=[]
for b,_ in B:
    classes={}
    for e,(s,t) in edge.items():
        ans=tuple(output(s,t,f,g) for f,g in combinations(b,2))
        classes.setdefault(ans,set()).add(e)
    assert len(classes)==7 and (0,0,0) not in classes
    for m in classes.values():
        assert sorted(t for e in m for t in e)==list(V)
        match.append(frozenset(m))
M=[[int(e in m) for e in edge] for m in match]
assert len(set(match))==105 and rank(M)==21
print('28 edges, 105 different perfect matchings, rank 21, dimension 7')
for i in V:
    L=Counter({(0,0):F(1)})
    for e,st in edge.items():
        if i not in e:L[st]=F(1,3)
    assert len(L)==22
    audit(L)
print('Eight exceptional laws checked')
kinds=Counter()
for i,j,k in combinations(V,3):
    L=mix([F(1,3)]*3,[graphs[i],graphs[j],graphs[k]])
    f=audit(L)
    assert len(L)==19
    pr=f[0]*f[1]*f[2]*f[3]
    kinds[pr>0]+=1
    if pr>0:assert sum(x*x for x in f)==F(4,3)
print('All triples of graphs at equal shares, by positive product',sorted(kinds.items()))
# Necessary support constraints for at least five rows of size at most two, at most one singleton.
h=Counter()
for n in range(5,9):
    for S in combinations(V,n):
        L=set(V)-set(S)
        for a,b,c,d in product(range(2),range(2),range(2),V):
            D=[d^linear(a,b,c,s) for s in V]
            nzero=sum(D[s]==0 for s in S)
            cost=2*n-nzero+3*len(L)
            if nzero>1 or cost>19:continue
            if any(sum(dot(s^t,D[s]) for s in S)<n-1 for t in L):continue
            h[cost,nzero]+=1
            if L:
                assert cost==19
                if not nzero:
                    assert len(set(D))==1 and d
                    assert len({dot(t,d) for t in L})==1
assert set(h)=={(16,0),(19,0)}
print('Necessary affine field tests by (minimum size, singletons)',sorted(h.items()))
# At equal shares, one singleton. Continuously move toward 0, 1/2, 1/2.
pick=[next(g for g in graphs if audit(g)[x]==-1 and sum(audit(g))==2) for x in range(1,4)]
for a in [F(1,3),F(1,5),F(1,100)]:
    L=mix([a,(1-a)/2,(1-a)/2],pick)
    f=audit(L)
    assert len(L)==19 and f==(1,1-2*a,a,a)
    assert 1-sum(x*x for x in f)/4==1-a*a-(1-a)**2/2
print('Positive 19-response construction above one half checked')
