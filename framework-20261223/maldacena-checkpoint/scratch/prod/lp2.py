import numpy as np, itertools, time, sys
from scipy.optimize import linprog
from scipy.sparse import coo_matrix
from collections import Counter
exec(open('<scratch>/prod/star.py').read().split("rng=np.random")[0].replace("from scipy.optimize import minimize",""))
def edges(n):
    P=list(itertools.combinations(range(n),2)); ix={e:i for i,e in enumerate(P)}
    return len(P),[(ix[(a,b)],ix[(b,c)],ix[(a,c)]) for a,b,c in itertools.combinations(range(n),3)]
def test(n,L,beta,name):
    """is (sum x^beta)(sum over lines bc/a+..) - n (sum over lines (x^(beta-1)) b c ...) >= 0 by weighted averages? one right term, use averaged over the symmetry"""
    t=time.time(); mon=Counter(); 
    for l in L:
        for i in range(3):
            a=l[i]; b,c=[l[j] for j in range(3) if j!=i]
            for p in range(n):
                v=[0.]*n; v[p]+=beta; v[b]+=1; v[c]+=1; v[a]-=1; mon[tuple(v)]+=1
    rhs=Counter()
    for l in L:
        for i in range(3):
            a=l[i]; b,c=[l[j] for j in range(3) if j!=i]; v=[0.]*n; v[a]+=beta-1; v[b]+=1; v[c]+=1; rhs[tuple(v)]+=n
    # cancel what stands on both sides
    for v in list(rhs):
        k=min(rhs[v],mon.get(v,0)); rhs[v]-=k; mon[v]-=k
    M=[(np.array(v),k) for v,k in mon.items() if k>0]; R=[(np.array(v),k) for v,k in rhs.items() if k>0]
    I,U=len(M),len(R); E=np.array([v for v,_ in M]); rows,cols,vals=[],[],[]
    ii,uu=np.meshgrid(np.arange(I),np.arange(U),indexing="ij"); var=(ii*U+uu).ravel()
    rows=[ii.ravel(),I+uu.ravel()]; cols=[var,var]; vals=[np.ones(I*U)]*2
    for q in range(n):
        nz=np.flatnonzero(E[:,q]); a,b=np.meshgrid(nz,np.arange(U),indexing="ij"); rows.append(I+U+b.ravel()*n+q); cols.append((a*U+b).ravel()); vals.append(np.repeat(E[nz,q],U))
    A=coo_matrix((np.concatenate(vals),(np.concatenate(rows),np.concatenate(cols))),shape=(I+U+U*n,I*U)).tocsr()
    b=np.concatenate([[k for _,k in M],[k for _,k in R],np.concatenate([v*k for v,k in R])]).astype(float)
    r=linprog(np.zeros(I*U),A_eq=A,b_eq=b,bounds=(0,None),method="highs",options={"time_limit":25})
    print(name,"kinds",n,"beta",beta,"averaging proof:",{0:"YES",2:"no"}.get(r.status,r.status),round(time.time()-t,1),"s",flush=True); return r,M,R
if __name__=="__main__":
    n,L=edges(5)
    for beta in (1,1.5,2,2.5,3,4,6): test(n,L,beta,"pairs of 5 points")
