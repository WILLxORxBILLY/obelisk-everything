"""Exact positive-delay test for finite rational public tables.
Each request (i,j,tests,p) specifies a cylinder, where tests is a sequence
of triples (slot 0 or 1, probe index, value). i=0..B+A-1 names a
transient date or a tail representative and j=0..D a same-date or
positive-delay representative. Use first slots for marginals. Supply all
required cells, including zero cells on offered actions."""
from fractions import Fraction as F
from itertools import product
from math import lcm
from pathlib import Path
import json

def simplex(M,b):
    # Phase I with Bland's rule and the transformation matrix retained
    # in the last m columns. All right hand sides are nonnegative.
    m,n=len(b),len(M[0])
    assert min(b)>=0
    basis=list(range(n,n+m))
    T=[[F(x) for x in row]+[F(i==j) for j in range(m)]+[F(v)] for i,(row,v) in enumerate(zip(M,b))]
    # Maximize minus total artificial mass. z + reduced costs * x = rhs.
    T.append([F(0)]*n+[F(1)]*m+[F(0)])
    def sub(i,j):
        a=T[i][basis[j]]
        if a:T[i]=[x-a*y for x,y in zip(T[i],T[j])]
    for i in range(m):sub(m,i)
    while True:
        k=next((k for k,r in enumerate(T[-1][:-1]) if r<0),None)
        if k is None:break
        _,_,i=min((row[-1]/row[k],basis[i],i) for i,row in enumerate(T[:-1]) if row[k]>0)
        basis[i]=k
        T[i]=[x/T[i][k] for x in T[i]]
        for j in range(m+1):
            if i!=j:sub(j,i)
    if T[-1][-1]==0:
        w={j:T[i][-1] for i,j in enumerate(basis) if j<n and T[i][-1]}
        assert all(x>0 for x in w.values())
        assert all(sum(w[j]*row[j] for j in w)==q for row,q in zip(M,b))
        return w,None
    y=[1-z for z in T[-1][n:-1]]
    assert sum(x*q for x,q in zip(y,b))>0
    assert all(sum(x*v for x,v in zip(y,col))<=0 for col in zip(*M))
    return None,{i:v for i,v in enumerate(y) if v}

def solve(B,A,D,names,colors,requests):
    assert B>=0 and min(A,D,names,colors)>0
    L=lcm(A,D)
    L*=max(1,(B+L-1)//L)
    tables=list(product(range(colors),repeat=names*L))
    groups=[(0,0,(),F(1)),*requests]
    M=[];b=[];rows=[]
    for idx,(i,j,cells,p) in enumerate(groups):
        assert 0<=i<B+A and 0<=j<=D and 0<=p<=1
        assert all(h in (0,1) and 0<=a<names and 0<=y<colors for h,a,y in cells)
        for r in ([i] if i<B else [(i+k*A)%L for k in range(L//A)]):
            for lag in ([0] if not j else range(j,L+1,D)):
                M.append([int(all(t[((r+lag*h)%L)*names+a]==y for h,a,y in cells)) for t in tables])
                b.append(p);rows.append([idx,r,lag])
    w,y=simplex(M,b)
    return dict(period=L,requests=groups,columns=len(tables),rows=len(rows),witness=None if w is None
        else [[tables[j],v] for j,v in w.items()],separator=None if y is None else [[rows[i],v] for i,v in y.items()])

def test():
    ex={}
    for m in (2,3,4,5):
        q=F(1,m)
        req=[(0,j,[(0,0,x),(1,0,y)],q*(x==y) if j in (0,m) and x else
             (1-q if j in (0,m) and y==0 else 0) if j in (0,m) else
             (1-2*q,q,q,0)[2*x+y]) for j in range(m+1) for x,y in product(range(2),repeat=2)]
        doc=solve(0,1,m,1,2,req)
        assert len(doc['witness'])==m
        ex['marks'+str(m)]=doc
    # At date zero alone force a one. Later, the unrestricted periodic
    # first marginal must also hold on a physical return to the root.
    for p in (0,1):
        doc=solve(1,1,1,1,2,[(0,0,[(0,0,1)],1),(1,0,[(0,0,1)],p)])
        assert (doc['witness'] is not None)==bool(p)
        ex['overlay'+str(p)]=doc
    req=[(0,0,[(0,a,x),(1,(a+1)%3,y)],F(x!=y,2)) for a,x,y in product(range(3),range(2),range(2))]
    ex['odd']=solve(0,1,1,3,2,req)
    assert ex['odd']['separator']
    Path('data/decisions.json').write_text(json.dumps(ex,default=str,separators=(',',':'),sort_keys=True)+'\n')
    print('exact LP: marks 2..5, both transient overlays and odd obstruction, primal or dual verified')
if __name__=='__main__':test()
