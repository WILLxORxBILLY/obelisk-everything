"""Whole-pair, three-name, one-exception solver in sign correlations."""
from fractions import Fraction as F
from itertools import product,combinations,permutations
import sys
from pathlib import Path
sys.path.insert(0,str(Path('../06').resolve()))
import importlib.util
_spec=importlib.util.spec_from_file_location("positive06",Path("../06/decide.py"))
_old=importlib.util.module_from_spec(_spec);_spec.loader.exec_module(_old)
simplex=_old.simplex
from machine import save
def dates(n,local=(),step=(),tail=()):
    """Arguments are lists of (first,second,correlation) with zero-based indices.
    For <=3 names with one step complete, otherwise tests period two only."""
    U=list(product((-1,1),repeat=n))
    W=list(product(U,repeat=2))
    M=[[1]*len(W)];rhs=[F(1)]
    for d in (0,1):
        for i in range(n):
            M.append([int(w[d][i]==1) for w in W]);rhs.append(F(1,2))
        for menu,gaps in ((local,(0,)),(step,(1,)),(tail,(0,1))):
            for i,j,r in menu:
                assert 0<=i<n and 0<=j<n and -1<=F(r)<=1
                for g in gaps:
                    M.append([int(w[d][i]==w[d^g][j]) for w in W])
                    rhs.append((1+F(r))/2)
    law,y=simplex(M,rhs)
    if y:return dict(dual=y)
    return dict(positive=[[W[j],v] for j,v in law.items()])
def one(m,local=(),step=(),tail=()):
    assert 1<=m<=3 and len(step)<=1
    return dates(m,local,step,tail)
def controls():
    results={}
    for name,m,l,s,t,ok in [
     ('triangle',3,[(0,1,-1),(1,2,-1),(0,2,-1)],[],[],False),
     ('mediated',3,[(1,2,F(1,3)),(0,1,0)],[(0,1,1)],[(0,2,F(1,3))],True),
     ('blocked',3,[(1,2,0)],[(0,1,1)],[(0,2,1)],False),
     ('flip',1,[],[(0,0,-1)],[],True),('freeze',1,[],[(0,0,-1)],[(0,0,1)],False),
     ('alternating',2,[(0,1,-1)],[(0,1,1)],[],True),
     ('opposite',3,[(0,1,F(1,3))],[(0,1,-1)],[(1,2,F(1,3))],True)]:
        r=one(m,l,s,t)
        assert ('positive' in r)==ok,name
        results[name]=dict(names=m,local=l,step=s,tail=t,result=r)
    assert 'dual' in dates(2,step=[(0,1,1),(1,0,-1)])
    # Exchangeability on simultaneous triples, without a product assumption.
    cases=0
    for w in product(range(5),repeat=4):
        if not sum(w):continue
        P={}
        for j,(u,v) in enumerate(product((-1,1),repeat=2)):
            P[u,v,1]=P[-u,-v,-1]=w[j]
        if sum(c*z*(x-y) for (x,y,z),c in P.items()):continue
        assert all(P[x,y,z]==P[y,x,z] for x,y,z in P)
        cases+=1
    save('decisions',results)
    print('Exact simplex:',len(results),'menus,',cases,'exchange laws and period-four obstruction')
if __name__=='__main__':controls()

def cap(m,s,local=(),step=(),tail=()):
    """Exact at most s positive seeds. Enumerate vertices of the weight simplex
    intersected with a candidate set of subset equations, then simple cycles."""
    from math import comb
    assert m>=1 and s>=1
    local,step,tail=map(list,(local,step,tail))
    targets={F(1,2)}|{(1+F(r))/2 for _,_,r in local+step+tail}
    bits=list(product((0,1),repeat=s))
    # Every extreme point is determined by normalization plus s-1 rows from
    # this catalogue, including the nonnegativity walls.
    rows=[(v,t) for v in bits[1:-1] for t in sorted(targets|{F(0)})]
    live={(0,i) for i,j,r in step}|{(1,j) for i,j,r in step}
    z=min(k for k in range(m+1) if any(all((0,i) in a or (1,j) in a for i,j,r in step)
        for a in combinations(sorted(live),k)))
    limit=comb(s,s//2)**z
    seen=set()
    for eq in combinations(rows,s-1):
        w,_=simplex([[1]*s]+[list(a) for a,r in eq],[F(1)]+[r for a,r in eq])
        if not w:continue
        w=tuple(sorted(w.values()))
        if w in seen:continue
        seen.add(w)
        fair=[v for v in product((-1,1),repeat=len(w)) if not sum(a*b for a,b in zip(v,w))]
        def good(x,y,menu):
            return all(sum(q*a*b for q,a,b in zip(w,x[i],y[j]))==F(g) for i,j,g in menu)
        pts=[v for v in product(fair,repeat=m) if good(v,v,local+tail)]
        def compatible(x,y):return good(x,y,tail) and good(y,x,tail)
        # Explicit stack avoids a dependency on the recursion limit.
        for r,u in enumerate(pts):
            stack=[(u,)]
            while stack:
                path=stack.pop()
                x=path[-1]
                if good(x,u,step):return dict(weights=w,columns=path,cut=limit)
                if len(path)<limit:
                    for y in pts[r+1:]:
                        if y not in path and good(x,y,step) and all(compatible(y,v) for v in path):
                            stack.append(path+(y,))
    return None
if __name__=='__main__':
    h=cap(2,2,step=[(0,1,1),(1,0,-1)])
    assert h and len(h['columns'])==4 and not cap(2,1)
    assert not cap(1,3,step=[(0,0,-1)],tail=[(0,0,1)])
    assert cap(2,4,local=[(0,1,0)],step=[(0,1,1)])
    print('Support cap: two seeds meet the four-date cut sharply, contradictory tail rejected')
    save('cut',h)
