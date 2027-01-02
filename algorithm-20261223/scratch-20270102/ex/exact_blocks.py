import sys, itertools, random
from fractions import Fraction as Fr
sys.path.insert(0,'/home/user/obelisk-everything/algorithm-20261223/checks')
import numpy as np
src=open('/home/user/obelisk-everything/algorithm-20261223/checks/forced_replays.py').read()
a=src.index('def frame_rep'); b=src.index('def coherent_blocks')
exec(src[a:b])
def exact_blocks(X,mv,view,seed=1):
    M=len(X); parent=list(range(M*M))
    def find(x):
        while parent[x]!=x: parent[x]=parent[parent[x]]; x=parent[x]
        return x
    for m in mv:
        for u in range(M):
            if m[u] is None: continue
            for v in range(M):
                if m[v] is None: continue
                p,q=find(u*M+v),find(m[u]*M+m[v])
                if p!=q: parent[p]=q
    comps={}; bad=set()
    for u in range(M):
        for v in range(M):
            r_=find(u*M+v); comps.setdefault(r_,[]).append((u,v))
            if view[u]!=view[v]: bad.add(r_)
    keys=[k for k in comps if k not in bad]; idx={k:i for i,k in enumerate(keys)}; r=len(keys)
    B=[np.zeros((M,M),dtype=np.int64) for _ in keys]
    for k in keys:
        for u,v in comps[k]: B[idx[k]][u,v]=1
    orbit_of=np.full((M,M),-1)
    for k in keys:
        for u,v in comps[k]: orbit_of[u,v]=idx[k]
    rep=[comps[k][0] for k in keys]
    def coords(A):            # express a matrix in the orbit basis, exactly; None if it is not in the span
        c=[int(A[rep[i]]) for i in range(r)]
        R=sum(ci*Bi for ci,Bi in zip(c,B)) if r else np.zeros((M,M),dtype=np.int64)
        return c if np.array_equal(R,A) else None
    # structure constants and commutativity, exactly
    struct={}
    for i in range(r):
        for j in range(r):
            P=B[i]@B[j]; c=coords(P)
            if c is None: return None,'not closed'
            struct[(i,j)]=c
    comm=all(struct[(i,j)]==struct[(j,i)] for i in range(r) for j in range(r))
    trace=[int(np.trace(Bi)) for Bi in B]
    rng=random.Random(seed)
    for attempt in range(6):
        cY=[0]*r
        for i in range(r):
            t=rng.randint(1,9); cY[i]+=t
            j=keys.index(find(rep[i][1]*M+rep[i][0])) if find(rep[i][1]*M+rep[i][0]) in idx else None
            if j is not None: cY[j]+=t          # symmetric: add the transpose orbit
        mul=lambda x,y:[sum(Fr(x[i])*y[j]*struct[(i,j)][k] for i in range(r) if x[i] for j in range(r) if y[j]) for k in range(r)]
        one=coords(np.eye(M,dtype=np.int64))
        # minimal polynomial of Y by Krylov in the r-dimensional algebra
        powers=[[Fr(v) for v in one]]
        while True:
            nxt=mul(powers[-1],cY); powers.append(nxt)
            A=[list(p) for p in powers]
            # rank test by elimination
            rows=[row[:] for row in A]; rank=0; cols=r
            piv_rows=[]
            mat=[row[:] for row in rows]
            # solve: is the last power a combination of the earlier ones?
            m_=len(mat)-1
            # Gaussian elimination on columns of the system sum a_i powers_i = powers_m
            aug=[[mat[i][k] for i in range(m_)]+[mat[m_][k]] for k in range(r)]
            pr=0; pivc=[]
            for c in range(m_):
                p=next((i for i in range(pr,r) if aug[i][c]!=0),None)
                if p is None: continue
                aug[pr],aug[p]=aug[p],aug[pr]
                for i in range(r):
                    if i!=pr and aug[i][c]!=0:
                        f=aug[i][c]/aug[pr][c]; aug[i]=[x-f*y for x,y in zip(aug[i],aug[pr])]
                pivc.append(c); pr+=1
            consistent=all(aug[i][m_]==0 for i in range(pr,r))
            if consistent:
                coef=[Fr(0)]*m_
                for i,c in enumerate(pivc): coef[c]=aug[i][m_]/aug[i][c]
                deg=m_; break
        if deg!=r: continue                     # not generic: eigenvalues collide
        poly=[-c for c in coef]+[Fr(1)]          # t^deg - sum coef_i t^i
        bound=int(max(abs(x) for x in cY))*M
        roots=[t for t in range(-bound,bound+1) if sum(c*t**i for i,c in enumerate(poly))==0]
        if len(roots)!=r: return None,'does not split over the integers'
        blocks=[]
        for lam in roots:
            E=[Fr(v) for v in one]
            for mu in roots:
                if mu==lam: continue
                YmI=[cY[k]-mu*one[k] for k in range(r)]
                E=[x/(lam-mu) for x in mul(E,YmI)]
            d=sum(e*tr for e,tr in zip(E,trace))
            blocks.append(d)
        return sorted(blocks),('commutative' if comm else 'NOT commutative')
    return None,'no generic element found'
import time
t0=time.time()
for name,E_,S in [("path, sensor 1-2",[(0,1),(1,2),(2,3),(3,4)],[(0,1)]),("plus 3-5",[(0,1),(1,2),(2,3),(3,4),(2,4)],[(0,1)]),
                  ("plus 3-5, sensor 2-3",[(0,1),(1,2),(2,3),(3,4),(2,4)],[(1,2)])]:
    X,mv,view=descent_model(5,E_,{e:e for e in E_},S)
    print(name,exact_blocks(X,mv,view))
print(time.time()-t0)
