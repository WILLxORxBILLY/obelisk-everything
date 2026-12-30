"""Finite support solver for any supplied linear table of experiments.
Rows act on a basis of independent admitted differences. A setting has a list
of snapshots. A snapshot is a list of outcome rows. Half factors cancel.
"""
from fractions import Fraction as Q
from itertools import product,combinations
from gates import dot
def forms(outputs):
    if not outputs:return set()
    return {tuple(sum(s*v for s,v in zip(signs,col)) for col in zip(*outputs))
            for signs in product((-1,1),repeat=len(outputs))}
def reduce(rows,d):
    R=[list(map(Q,row)) for row in rows]
    piv=[]
    for j in range(d):
        i=len(piv)
        k=next((k for k in range(i,len(R)) if R[k][j]),None)
        if k is None:continue
        R[i],R[k]=R[k],R[i]
        R[i]=[v/R[i][j] for v in R[i]]
        for k in range(len(R)):
            if k!=i and R[k][j]:R[k]=[a-R[k][j]*b for a,b in zip(R[k],R[i])]
        piv.append(j)
    return R[:len(piv)],piv
def sharp(target,settings,aggregate=False):
    if not target or not target[0]:return Q(0),()
    d=len(target[0])
    snaps=[o for gate in settings for o in gate]
    tests=[v for o in snaps for v in o]
    R,piv=reduce(tests,d)
    for j in set(range(d))-set(piv):
        x=[Q(k==j) for k in range(d)]
        for i,row in zip(piv,R):x[i]=-row[j]
        if any(dot(x,r) for r in target):return None,tuple(x)
    n=len(piv)
    if n==0:return Q(0),()
    B=set().union(*(forms(o) for o in ([tests] if aggregate else snaps)))
    A=sorted({tuple(row[i] for i in piv) for row in B if any(row)})
    # Among parallel inequalities of the same orientation, only the tightest matters.
    unique={}
    for row in A:
        k=abs(next(x for x in row if x))
        u=tuple(x/k for x in row)
        if k>unique.get(u,(0,))[0]:unique[u]=(k,row)
    A=[row for _,row in unique.values()]
    best=-1
    for active in combinations(A,n):
        R,p=reduce([a+(1,) for a in active],n)
        if len(p)<n:continue
        y=[row[-1] for row in R]
        if any(dot(row,y)>1 for row in A):continue
        x=[Q(0)]*d
        for i,a in zip(piv,y):x[i]=a
        val=sum(abs(dot(x,r)) for r in target)
        if val>best:best,witness=val,tuple(x)
    assert best>=0
    return best,witness

def minimum(target,gates,bound=None,aggregate=False):
    for n in range(len(gates)+1):
        for menu in combinations(range(len(gates)),n):
            c,x=sharp(target,[gates[i] for i in menu],aggregate)
            if c is not None and (bound is None or c<=bound):return menu,c,x
    return None

def basis(m,n,edges):
    # Solve the homogeneous zero-margin equations even on disconnected supports.
    R,p=reduce([[int(i==a) for i,j in edges] for a in range(m)]+
               [[int(j==b) for i,j in edges] for b in range(n)],len(edges))
    free=[k for k in range(len(edges)) if k not in p]
    return [tuple(-R[p.index(i)][k] if i in p else Q(i==k) for k in free)
            for i in range(len(edges))]
def panel(m,n,edges):
    T=basis(m,n,edges)
    return T,[[[tuple(sum(row[h] for (a,b),row in zip(edges,T)
                   if b==k and ((mask>>a)&1)==v) for h in range(len(T[0])))
                for k in range(n) for v in (0,1)]] for mask in range(1,2**(m-1))]
if __name__=='__main__':
    t,g=panel(4,2,list(product(range(4),range(2))))
    assert minimum(t,g)[1]==3
    assert minimum(t,g,Q(3,2))[0]==(2,4,5)
    assert len(minimum(t,g,1)[0])==7
    assert sharp(g[0][0],[g[0],g[0]],True)[0]==Q(1,2)
    # A rank-deficient reader can suffice for a weaker response menu.
    assert sharp(g[0][0],[g[0]])[0]==1
    t,g=panel(4,3,[(0,0),(0,1),(1,1),(1,0),(2,2),(3,2)])
    assert len(t[0])==1 and minimum(t,g,1)[0]==(0,)
    t,g=panel(3,3,list(product(range(3),range(3))))
    assert sharp(t,g)[0]==Q(3,2)
    print('general LP verified full, sparse, rank-deficient and aggregate controls')
