"""Complete positive, odd, tied six-site catalogue. Costs use distinct observation menus."""
from native import *
from source.model import close
from itertools import combinations
from collections import Counter
def mul(W,x,y):return total(w for w in W if dot(w,x) and dot(w,y))
def defect(W,x,y):
    p=mul(W,x,y)
    return p^mul(W,x,p)
E=axes(6);B=public(6)
def pop():
    X=set(E)
    while True:
        Y=X|{i^j for i in X for j in X if dot(i,B[j])}
        if X==Y:return sorted(X)
        X=Y
def mon(v):return sum(v<<(6*i) for i in bits(v))
def subsets():
    X=[i for i in pop() if dot(i,i)]
    W=total(map(mon,E));H=defaultdict(list)
    for i in range(1024):H[total(mon(X[j]) for j in bits(i))].append(i)
    L=[]
    for j in range(1024):
        for i in H[W^total(mon(X[10+k]) for k in bits(j))]:
            L.append([X[k] for k in bits(i+1024*j)])
    return sorted(L,key=lambda v:(len(v),v))
from source.codes import Field
def h(w,p):
    return total(1<<((i<<p)+j) for i in bits(w) for j in bits(w) if i!=j)
def trial():
    # f_i = t^i. Inspect every local dependence of <= k+1 terms.
    odd=[v for v in range(64) if dot(v,v)]
    rel=[0,0,0]
    for n in range(1,4):
        for A in combinations(odd,n):
            if any(total(h(w,p) for w in A) for p in [1,2,3]):continue
            assert total(mon(w) for w in A)==mon_diag(total(A))
            rel[n-1]+=1
    # All simple positive calibrated lists of width <=8 on the actual rank-six menu.
    L=[W for W in subsets() if len(W)<=8]
    R=[f for f in L if len(f)==6]
    # Exact bit multiplicities, including zero opportunities. 64 evaluations, 6 components.
    F=Field(6);counts=Counter()
    for t in range(64):
        a=[1]
        for i in range(5):a.append(F.mul[a[-1]][t])
        for p in range(1,4):
            a=[F.mul[u][u] for u in a]
            b=[1]
            for i in range(5):b.append(F.mul[b[-1]][t])
            for i in range(6):
                for j in range(6):
                    x=pack(u>>i&1 for u in a);y=pack(u>>j&1 for u in b)
                    counts[x,y]+=1
    assert sum(counts.values())==64*3*36
    gaps=[]
    for base in R:
        for W in L:
            A=[coord(base,w) for w in W]
            gap=sum(n*(mul(A,x,y)^(x&y)).bit_count() for (x,y),n in counts.items())
            assert (gap==0)==all(mul(A,x,y)==x&y for x in E for y in E)
            if gap:
                assert gap>=64-45
                gaps.append(gap)
    assert len(gaps)==len(R)*(len(L)-1)
    obj=dict(relations=rel,banks=len(L),proposals=len(R),length=64*3*36*6,minimum=min(gaps),
             tested=len(R)*len(L),hist=sorted(Counter(gaps).items()))
    print('bounded',str(obj)[:118])
    Path('data/bounded.json').write_text(json.dumps(obj,indent=1)+'\n')
def mon_diag(v):return total(1<<(7*j) for j in bits(v))
if __name__=='__main__':trial()
