"""Exact dimension for rational squared bias. Report 11, extending 10. Use four.py for the decic.
The full branch uses z3-solver for real polynomial feasibility. No floating acceptances.
Example: python3 price.py 9 16/25.  Add --emit folder for a complete list of residual tests."""
import argparse
from pathlib import Path
from fractions import Fraction as F
import json

def bounds(n,p):
    if n<1 or p<=0 or p>1:
        raise ValueError('positive n and 0 < squared bias <= 1 required')
    if p<=F(1,2):
        return None,n-n%2,n-n%2,'Pauli'
    if p==1:
        return None,0,0,'perfect'
    q=1-p
    r=(q.denominator+q.numerator-1)//q.numerator
    lo=2*n//(2*r-1)
    hi=(n-1)//(r-1)
    if q*r==1:
        return r,lo,lo,'saturation'
    if (1+(r-2)*q)**2>=4*p:
        return r,hi,hi,'chain'
    if (5*r-1)*q>=5:
        j=min(r,(4*q)//(1-(r-1)*q)-3)
        lo=max(lo,(j+1)*n//((r-1)*(j+1)+1))
    elif hi>=3 and n==(r-1)*hi+1:
        # A saving-hi tree would consist entirely of degree-r single savers.
        # Any three consecutive ones restrict to a forbidden triple.
        hi-=1
    if hi>lo and hi>=4 and F(2,3)<1/q-(r-1)<=F(4,5):
        from four import four
        if four(p):
            lo=max(lo,4*n//(4*r-3))
        elif n==(r-1)*hi+1:
            hi-=1
    return r,lo,hi,'integer, hubs and path'  if lo==hi else 'tree'

def trees(k):
    """All increasing parent arrays, covering every rooted tree.
    Redundancy is removed by recursively sorting unlabelled decorated branches."""
    if k==1:
        yield ()
    else:
        for prev in trees(k-1):
            for parent in range(k-1):
                yield prev+(parent,)

def compositions(total,k,minimum):
    if k==1:
        if total>=minimum:
            yield (total,)
        return
    for x in range(minimum,total-(k-1)*minimum+1):
        for tail in compositions(total-x,k-1,minimum):
            yield (x,)+tail

def candidates(j,s,r,p):
    extra=j-1-(r-1)*s
    if extra<0 or s<1:return
    seen=set()
    for k in range(1,s+1):
        for sv in compositions(s,k,1):
            for av in compositions(extra,k,0):
                deg=tuple((r-1)*u+1+v for u,v in zip(sv,av))
                if any(u>(1-p)*d for u,d in zip(sv,deg)):continue
                for par in trees(k):
                    adj=[[] for _ in range(k)]
                    for child,parent in enumerate(par,1):
                        adj[child].append(parent)
                        adj[parent].append(child)
                    leaves=[deg[v]-len(row) for v,row in enumerate(adj)]
                    if min(leaves)<0:continue
                    def canon(v,prev):
                        return sv[v],deg[v],tuple(sorted(canon(w,v) for w in adj[v] if w!=prev))
                    key=min(canon(i,None) for i in range(k))
                    if key in seen:continue
                    seen.add(key)
                    yield dict(parents=par,degree=deg,savings=sv,leaves=leaves)

def skeleton(row):
    h=[a-b for a,b in zip(row['degree'],row['savings'])]
    color=[0]
    edges=[]
    for i,j in enumerate(row['parents'],1):
        color.append(1-color[j])
        edges.append((i,j))
    for i,a in enumerate(row['leaves']):
        for _ in range(a):
            edges.append((i,len(h)))
            h.append(1)
            color.append(1-color[i])
    side=[0,0]; ix=[]
    for t,l in zip(color,h):
        ix.append(range(side[t],side[t]+l))
        side[t]+=l
    return side,[(ix[v],ix[u]) if color[u] else (ix[u],ix[v]) for u,v in edges]

def trim(row,p):
    """Compress private leaves. Returns bi-dimensions, (row indices, column indices, squared goal, bank?)."""
    n=len(row['degree'])
    low=[]; col=[0]; sizes=[0,0]; core=[]
    for child,parent in enumerate(row['parents'],1):
        col.append(1-col[parent])
        core.append((parent,child))
    def fresh(c,k):
        start=sizes[c]
        sizes[c]+=k
        return range(start,sizes[c])
    for i,(d,s,a) in enumerate(zip(row['degree'],row['savings'],row['leaves'])):
        low.append(fresh(col[i],min(d-s,d-a)))
    requests=[(low[v],low[u],p,False) if col[u] else (low[u],low[v],p,False) for u,v in core]
    for i,(d,s,a) in enumerate(zip(row['degree'],row['savings'],row['leaves'])):
        goal=a*p-max(0,a-s)
        if goal<=0:continue
        z=fresh(1-col[i],min(s,a))
        requests.append((z,low[i],goal,True) if col[i] else (low[i],z,goal,True))
    return sizes,requests

def decision(row,p,compress=True):
    """Equations of 02 using complex matrices. Witness norms need only inequalities."""
    import z3 as z
    A=z.Reals
    def pair(t):return tuple(A(t+'x '+t+'y'))
    def norm(x):return x[0]**2+x[1]**2
    def prod(x,y):return x[0]*y[0]-x[1]*y[1],x[0]*y[1]+x[1]*y[0]
    def conj(x):return x[0],-x[1]
    def dot(xs,ys):
        return tuple(sum(t) for t in zip(*(prod(x,y) for x,y in zip(xs,ys))))
    if compress:
        (a,b),es=trim(row,p)
    else:
        (a,b),edges=skeleton(row)
        es=[(ix,jx,p,False) for ix,jx in edges]
    # Stack norm slack under the contraction, triangular QR gauge on the slack.
    mat=[[pair(f'u{i}_{j}') if i<=a+j else (0,0) for j in range(b)] for i in range(a+b)]
    sol=z.SolverFor('QF_NRA')
    for i in range(b):
        sol.add(mat[a+i][i][1]==0,mat[a+i][i][0]>=0)
        for j in range(i,b):
            re,im=dot([conj(M[i]) for M in mat],[M[j] for M in mat])
            sol.add(re==int(i==j),im==0)
    for e,(rr,cc,goal,bank) in enumerate(es):
        if bank or len(rr)==1 or len(cc)==1:
            sol.add(goal.denominator*sum(norm(mat[i][j]) for i in rr for j in cc)>=goal.numerator)
            continue
        w=[pair(f'w{e}_{j}') for j in cc] if len(cc)>1 else [(1,0)]
        if len(cc)>1:
            sol.add(sum(norm(x) for x in w)==1,w[0][1]==0,w[0][0]>=0)
        zed=[]
        for i in rr:
            val=pair(f'g{e}_{i}')
            out=dot([mat[i][j] for j in cc],w)
            sol.add(val[0]==out[0],val[1]==out[1])
            zed.append(val)
        sol.add(goal.denominator*sum(norm(x) for x in zed)>=goal.numerator)
    return sol

def exact(n,p,emit=None):
    r,lo,hi,tag=bounds(n,p)
    if lo==hi:
        return 2*n-lo
    # Dynamic program over components, trying high savings first.
    import z3 as z
    tests=0
    cache={}
    if emit: Path(emit).mkdir(parents=True,exist_ok=True)
    def one(j,s):
        nonlocal tests
        if s==1:return j>=r
        if s==2:return j>=2*r-1
        if s==3 and j==3*r-2:return (1-p)*(5*r-1)>=5
        if s==4 and j==4*r-3:
            from four import four
            return four(p)
        if (j,s) in cache:return cache[j,s]
        ok=False
        for row in candidates(j,s,r,p):
            sol=decision(row,p)
            tests+=1
            if emit:
                path=Path(emit)/f'tree{tests:06d}'
                path.with_suffix('.smt2').write_text(sol.to_smt2())
                path.with_suffix('.json').write_text(json.dumps(row))
                continue
            verdict=sol.check()
            if verdict==z.unknown:raise RuntimeError(sol.reason_unknown())
            if verdict==z.sat:
                ok=True
                break
        cache[j,s]=ok
        return ok
    best=[0]
    for m in range(1,n+1):
        _,x,y,_=bounds(m,p)
        x=max(x,best[-1])
        if x<y:
            for s in range(y,0,-1):
                for j in range((r-1)*s+1,m+1):
                    if m>j and s+bounds(m-j,p)[2]<=x:continue
                    if m==j and s<=x:continue
                    if not emit and s+best[m-j]<=x:continue
                    if one(j,s):x=max(x,s+best[m-j])
                    if not emit and x==y:break
                if not emit and x==y:break
        best.append(x)
    if emit:
        print(f'wrote {tests} real decision tests, no solver verdict inferred')
        return None
    return 2*n-best[n]

if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('n',type=int)
    ap.add_argument('squared_bias',type=F)
    ap.add_argument('--emit')
    a=ap.parse_args()
    d=exact(a.n,a.squared_bias,a.emit)
    if d is not None:print(f'n = {a.n}, squared bias = {a.squared_bias}, D = {d}')
