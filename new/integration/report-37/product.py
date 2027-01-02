"""Assign every disconnected address in the ten-end comparison, with one rational table."""
from five import *
from four import labels,unit
from scipy import sparse
from fractions import Fraction
from math import lcm
import json,os
from pathlib import Path
m=os.environ['M']+'/'
def join(s,r,t):
    assert s.n==r.n+t.n
    def combine(X,Y,ind):
        left=tuple(i+t.n*(i>=r.n) for i in range(r.n*2))
        right=tuple(i+r.n*(1+(i>=t.n)) for i in range(t.n*2))
        return np.array([[ind[pairs(rel(p,left)+rel(q,right))]for q in Y]for p in X])
    M=combine(r.O,t.O,s.A)
    W=combine(r.U,t.U,s.E)
    x,y,e=np.indices((len(r.O),len(r.O),len(r.U))).reshape(3,-1)
    a,b,c=t.reps.T
    return s.idx(M[x[:,None],a],M[y[:,None],b],W[e[:,None],c]),r.idx(x,y,e)
def solve(B,y):
    # exact forward elimination on specified rows
    piv={}
    for i,(a,b) in enumerate(zip(B.indptr,B.indptr[1:])):
        row={k:Fraction(int(x))for k,x in zip(B.indices[a:b],B.data[a:b])}
        h=Fraction(int(y[i]))
        while row:
            j=max(row);p=row.pop(j)
            if j not in piv:
                piv[j]=({k:t/p for k,t in row.items()},h/p)
                break
            u,v=piv[j];h-=p*v
            for k,t in u.items():
                c=row.get(k,0)-p*t
                if not c:row.pop(k,None)
                else:row[k]=c
        else:assert h==0,(i,h)
    x={}
    for j,(row,h)in sorted(piv.items()):
        x[j]=h-sum(t*x.get(k,0)for k,t in row.items())
    print('assigned',len(x),'out of',B.shape[1])
    for i,(a,b) in enumerate(zip(B.indptr,B.indptr[1:])):
        assert sum(int(t)*x.get(j,0) for t,j in zip(B.data[a:b],B.indices[a:b]))==y[i]
    return x
def run():
    s,r,t,u=[Register(i)for i in [5,4,3,2]]
    z=np.array(json.load(open('certificates/32-8.json')),dtype=object)
    four=z[labels[(*r.reps.T,0)]]
    three=four[r.lift(t)]
    two=three[t.lift(u)]
    old=s.lift(r);nodes,low=join(s,u,t)
    p=np.r_[old,nodes.ravel()];v=np.r_[four*z[unit],np.outer(two[low],three).ravel()]
    p0,i,b=np.unique(p,return_index=True,return_inverse=True)
    assert np.array_equal(v,v[i[b]])
    print('addresses',len(p0),len(p),len(old))
    B=sparse.load_npz(m+'B1.npz')
    x=solve(B[p0],v[i])
    return dict(fixed=len(p0),new=len(p0)-len(old),rank=len(x),open=B.shape[1]-len(x))
if __name__=='__main__':print(run())
