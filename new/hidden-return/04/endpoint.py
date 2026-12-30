"""Test the sharp anchored equality case. One wait per permutation cycle type.
All sign maps up to overall sign. Arbitrary real preparation, solved exactly."""
from fractions import Fraction as F
from itertools import product
from controls import write
def partitions(n,lo=1):
    if not n:yield ()
    for z in range(lo,n+1):
        for q in partitions(n-z,z):yield (z,)+q
def perm(p):
    res=[]
    for z in p:
        i=len(res);res.extend([i+(j+1)%z for j in range(z)])
    return res
def solve(A,b):
    # Fraction-free forward elimination with every prescribed row, including pairs.
    a=[list(row)+[y] for row,y in zip(A,b)]
    r=0;n=len(a[0])-1
    for j in range(n):
        p=next((i for i in range(r,len(a)) if a[i][j]),None)
        if p is None:continue
        a[r],a[p]=a[p],a[r]
        for i in range(r+1,len(a)):
            if a[i][j]:
                x,y=a[i][j],a[r][j]
                for l in range(j,n+1):a[i][l]=y*a[i][l]-x*a[r][l]
        r+=1
    if any(row[-1] for row in a[r:]):return None
    # A consistent singular system would refute the initial linear independence test.
    assert r==n
    w=[F(0)]*n
    for i in reversed(range(n)):
        w[i]=(a[i][-1]-sum((v*x for v,x in zip(w,a[i][:-1])),F(0)))/a[i][i]
    assert all(sum(v*x for v,x in zip(w,row))==y for row,y in zip(A,b))
    return w
def run():
    rows=[]
    for n in range(3,10):
        count=good=0
        for p in partitions(n):
            W=perm(p)
            for s in product((-1,1),repeat=n-1):
                count+=1
                f=[(1,)*n,(1,)+s]
                for _ in range(n-2):f.append(tuple(f[-1][u] for u in W))
                rows2=f+[[x*y for x,y in zip(f[1],col)] for col in f[2:]]
                law=solve(rows2,[1]+[0]*(len(rows2)-1))
                if law is None or min(law)<0:continue
                good+=1
                assert law==[F(1,n)]*n
                assert all(sum(x*y for x,y in zip(u,v))==n*(i==j)
                           for i,u in enumerate(f) for j,v in enumerate(f))
        assert bool(good)==(n in (4,8))
        rows.append(dict(states=n,anchored_horizon=n-2,cycle_types=sum(1 for _ in partitions(n)),
                         signed_representatives=count,solutions=good))
    write('endpoint',rows)
    print('anchored equality census through nine states, all exact weights uniform',sum(r['signed_representatives'] for r in rows))
if __name__=='__main__':run()
