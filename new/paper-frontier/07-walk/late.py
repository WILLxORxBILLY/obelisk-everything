"""Exact rank extension with late probes, and Q=2 optimality certificates."""
import sys,json
from itertools import count
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from pairfold import *
import sympy as sy
assert __debug__

def exchange(m,extra,force=False):
    """Force an independent set, or use the factor-two volume rule."""
    P=plan(m)
    pool=P+[q for q in extra if q not in P]
    # Rows of R in current basis, updated via rank-one pivot.
    C=sy.Matrix(physical(m,pool))
    M=C*C[:len(P),:].inv()
    ids=list(range(len(P)))
    locked=set()
    def pivot(k,j):
        v=M[:,j]
        e=sy.zeros(1,len(ids))
        e[j]=1
        M[:,:]=M+v*(e-M[k,:])/M[k,j]
        ids[j]=k
    if force:
        for q in extra:
            k=pool.index(q)
            z,j=max((abs(M[k,j]),j) for j in range(len(P)) if j not in locked)
            assert z
            pivot(k,j)
            locked.add(j)
    else:
        while True:
            z,k,j=max((abs(M[i,j]),i,j) for i in range(M.rows) for j in range(M.cols))
            if z<=2:break
            pivot(k,j)
    assert M*C[ids,:]==C and M[ids,:]==sy.eye(len(ids))
    return sorted(pool[i] for i in ids)

def price(m):
    # One center tap of each parity. Compare to *all* times for last corner.
    i=(m-1)//2
    z=[[int(a==b==i)for a in range(m)]for b in range(m)]
    w=[[int({a,b}=={0,m-1})for a in range(m)]for b in range(m)]
    peak=F(0)
    previous=0
    for t in count(1):
        z,w=advance(z),advance(w)
        v=min(z[a][b]for a,b in cells(m)if (a+b-t)%2==0)

        level=F(max(w[j][j]for j in range(m)),4*4**t)
        assert level==F(w[i][i],4*4**t)
        if t%2==(m-1)%2:
            assert level==F(v,2*4**t) and previous>=level
        previous=F(v,2*4**t)
        if level>peak:peak,first=level,t
        if t>=(m+1)**2 and F(max(map(max,w)),4*4**t)<=peak:break
    extra=[(first-1,i),(first,i)]
    p=exchange(m,extra,True)
    def gap(s):return min(map(max,zip(*physical(m,s))))/2
    g=gap(p)
    assert gap(extra)==g==peak
    return dict(early=gap(plan(m)),probes=extra,plan=p,gap=g,upper=peak,optimal=g==peak,tail=t)

if __name__=='__main__':
    print(json.dumps({m:price(m)for m in range(3,17)},default=str,indent=1))
