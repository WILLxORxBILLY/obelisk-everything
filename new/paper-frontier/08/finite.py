"""Exact optimum and first attaining deadline among left-installed full bases."""
from pathlib import Path
from collections import defaultdict
from itertools import combinations_with_replacement as mult
import json,sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'07-walk'))
from pairfold import *
from late import exchange
assert __debug__

def differences(m,q):
    # Enumerate equal-margin fibres as multisets. Keep a single witness per ray sign.
    J=cells(m)
    table=defaultdict(list)
    out={}
    for w in mult(list(mult(range(m+1),2)),q):
        key=tuple(i for i,j in w),tuple(sorted(j for i,j in w))
        table[key].append(w)
    for choices in table.values():
        if len(choices)<2:continue
        vec={w:tuple(sum(a<=i and b<=j for a,b in w)for i,j in J)for w in choices}
        for u,v in combinations(choices,2):
            x=tuple(l-r for l,r in zip(vec[u],vec[v]))
            assert any(x)
            if next(i for i in x if i)<0:x=tuple(-i for i in x);u,v=v,u
            out.setdefault(x,(u,v))
    return out

def run(m,q):
    d=differences(m,q)
    width=(m+1)//2
    T=max(m-1,(m+1)**2//2)
    pool=[(t,i) for t in range(1,T+1) for i in range(width)]
    C=rows(m,pool)
    vs=[[(j,w)for j,w in enumerate(x) if w]for x in d]
    def mul(r,v):return abs(sum(r[j]*w for j,w in v))
    # Use one common integer denominator throughout.
    def val(j,v):return mul(C[j],v)<<(2*(T-pool[j][0]))
    def record(js):return [max(val(i,v)for i in js)for v in vs]
    left=min(record([pool.index(r)for r in plan(m)]))
    picks=list(range(len(pool)))
    # An arbitrary ray gives a trial ceiling. Prune on hitting it.
    g=4**T*q+1
    for h,v in enumerate(vs):
        a=0
        for j in picks:
            a=max(a,val(j,v))
            if a>=g:break
        if a<g:g,ix=a,h
    assert g>=left>0
    # Check the maximizer's infinite tail independently in cut space.
    Z=[[0]*m for _ in range(m)]
    for l,w in vs[ix]:
        i,j=cells(m)[l]
        Z[i][j]=Z[j][i]=w
    path=[]
    for t in range(1,T+1):
        Z=advance(Z)
        path.append(max(abs(Z[i][i])for i in range(width))<<(2*(T-t)))
    assert max(path)==2*g
    tail=T
    while max(abs(x)for row in Z for x in row)>2*g*4**(tail-T):
        Z=advance(Z);tail+=1
        assert max(abs(Z[i][i])for i in range(width))<=2*g*4**(tail-T)
    # Earliest every direction has attained threshold.
    first=[next(j for j in picks if val(j,v)>=g)for v in vs]
    deadline=max(m-1,pool[max(first)][0])
    cover=[{h for h,v in enumerate(vs) if val(j,v)>=g}for j in range(width*deadline)]
    needed=set(range(len(vs)))
    p=[]
    while needed:
        j=max(range(len(cover)),key=lambda j:len(cover[j]&needed))
        assert cover[j]&needed
        p.append(pool[j])
        needed-=cover[j]
    E=exchange(m,p,True)
    assert min(record([pool.index(r)for r in E]))==g and max(t for t,i in E)==deadline
    B=q*4**T
    key=list(d)
    return dict(n=m+1,Q=q,distinct=len(vs),left=F(left,B),optimal=F(g,B),deadline=deadline,
                cover=p,basis=E,worst=d[key[ix]],last=d[key[first.index(max(first))]],tail=tail)

if __name__=='__main__':
    events=[]
    for q,limit in [(3,11),(4,8)]:
        for m in range(3,limit):
            r=run(m,q)
            events.append(r)
            print(q,m+1,r['optimal'],r['deadline'],r['cover'],r['worst'],file=sys.stderr,flush=True)
    print(json.dumps(events,indent=1,default=str))
