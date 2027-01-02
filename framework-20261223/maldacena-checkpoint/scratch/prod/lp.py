import numpy as np, sys, itertools, time
from scipy.optimize import linprog
from scipy.sparse import lil_matrix, coo_matrix
exec(open('<scratch>/prod/star.py').read().split("rng=np.random")[0])
def edges(n): # kinds = pairs of n points
    P=list(itertools.combinations(range(n),2)); ix={e:i for i,e in enumerate(P)}
    return len(P),[(ix[(a,b)],ix[(b,c)],ix[(a,c)]) for a,b,c in itertools.combinations(range(n),3)]
def solve(n,L,name):
    t=time.time()
    mon=[]   # left monomials p * b c / a
    for l in L:
        for i in range(3):
            a=l[i]; b,c=[l[j] for j in range(3) if j!=i]
            for p in range(n):
                v={}; 
                for q,s in ((p,1),(b,1),(c,1),(a,-1)): v[q]=v.get(q,0)+s
                mon.append({q:s for q,s in v.items() if s})
    rhs=[(l[i],l[j]) for l in L for i,j in ((0,1),(1,2),(0,2))]
    # by symmetry one right monomial u is enough if we ask only group-averaged use; here all are kept when small
    I=len(mon); U=len(rhs)
    rows,cols,vals=[],[],[]; var=lambda i,u:i*U+u
    for i,m in enumerate(mon):
        for u in range(U):
            rows.append(i); cols.append(var(i,u)); vals.append(1.)
            rows.append(I+u); cols.append(var(i,u)); vals.append(1.)
            for q,s in m.items(): rows.append(I+U+u*n+q); cols.append(var(i,u)); vals.append(float(s))
    A=coo_matrix((vals,(rows,cols)),shape=(I+U+U*n,I*U)).tocsr()
    b=np.concatenate([np.ones(I),np.full(U,float(n)),np.zeros(U*n)])
    for u,(x,y) in enumerate(rhs): b[I+U+u*n+x]=n; b[I+U+u*n+y]=n
    r=linprog(np.zeros(I*U),A_eq=A,b_eq=b,bounds=(0,None),method="highs",options={"time_limit":60})
    print(name,"kinds",n,"lines",len(L),"averaging proof exists:",r.status==0,r.message[:60],round(time.time()-t,1),"s",flush=True)
    return r,mon,rhs
if __name__=="__main__":
    for k in (3,4,5): n,L=edges(k); solve(n,L,f"pairs of {k} points")
