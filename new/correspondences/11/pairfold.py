"""Exact PairFold acquisition. All indices below are zero based except time."""
from itertools import combinations
from math import comb
from fractions import Fraction as F

def plan(m):
    return [(t,i) for t in range(1,m) for i in range((m+1)//2)
            if not (m%2 and t%2==0 and i==m//2)]

def central(m):
    return [(t,i+t//2) for t in range(1,m) for i in range(m-t)]

def cells(m):
    return list(combinations(range(m),2))

def advance(x):
    m=len(x)
    return [[(x[i-1][j] if i else 0)+(x[i+1][j] if i+1<m else 0)
             +(x[i][j-1] if j else 0)+(x[i][j+1] if j+1<m else 0)
             for j in range(m)] for i in range(m)]

def rows(m,schedule):
    """Rows for 4^t y in coordinates X=2H. y is a cumulative vertical gap."""
    assert all(t>=1 and 0<=i<m for t,i in schedule)
    r={}
    for i in sorted({i for t,i in schedule}):
        x=[[int(i==a==b) for a in range(m)] for b in range(m)]
        ticks={t for t,k in schedule if k==i}
        for t in range(1,max(ticks)+1):
            x=advance(x)
            if t in ticks:r[t,i]=[x[a][b] for a,b in cells(m)]
    return [r[t,i] for t,i in schedule]

def physical(m,schedule):
    return [[F(v,4**t) for v in row] for row,(t,i) in zip(rows(m,schedule),schedule)]

def dot(a,b):
    return sum(x*y for x,y in zip(a,b,strict=True))

def solve(a,y):
    """Exact square solve by elimination over Q."""
    n=len(y)
    z=[list(map(F,row))+[F(b)] for row,b in zip(a,y,strict=True)]
    for k in range(n):
        p=next(i for i in range(k,n) if z[i][k])
        z[p],z[k]=z[k],z[p]
        s=z[k][k]
        z[k]=[v/s for v in z[k]]
        for j in range(n):
            if j!=k and z[j][k]:
                c=z[j][k]
                z[j]=[x-c*w for x,w in zip(z[j],z[k])]
    return [r[-1] for r in z]

def decode(m,y):
    """Anti-diagonal solve in cut space, consuming the chronological plan."""
    P=plan(m)
    A=rows(m,P)
    x=[0]*len(P)
    for D in range(1,2*m-2):
        J=[j for j,(a,b) in enumerate(cells(m)) if a+b==D]
        I=sorted((r for r,(t,i) in enumerate(P) if t+2*i==D),key=lambda r:P[r][1])
        assert len(J)==len(I)
        block=[[comb(t,a-i) if i<=a<=i+t else 0 for j in J for a,b in [cells(m)[j]]]
               for r in I for t,i in [P[r]]]
        assert block==[[A[r][j]for j in J]for r in I]
        rhs=[4**P[r][0]*F(y[r])-dot(A[r],x) for r in I]
        for j,q in zip(J,solve(block,rhs),strict=True):x[j]=q
    return x

def prep(n,a,b,flip):
    """Two positive half-mass atoms. The aligned table minus crossed has X_ab=1/2."""
    assert 0<=a<b<n-1
    w=[[0]*n for _ in range(n)]
    w[a][b+int(flip)]=w[a+1][b+1-int(flip)]=F(1,2)
    return w

def step(w):
    """Full positive mass evolution using the four directed attempted moves."""
    n=len(w)
    a=[[F(0)]*n for _ in range(n)]
    for i in range(n):
        for j in range(i,n):
            for di,dj in ((1,0),(-1,0),(0,1),(0,-1)):
                u,v=i+di,j+dj
                if not (0<=u<n and 0<=v<n):u,v=i,j
                a[min(u,v)][max(u,v)]+=F(w[i][j],4)
    return a

def record(w):
    n=len(w)
    return [sum(w[i][j] for j in range(k+1) for i in range(j+1)) for k in range(n-1)]

def trace(w,T):
    z=[record(w)]
    for _ in range(T):
        w=step(w)
        z.append(record(w))
    return z
