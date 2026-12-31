"""Exact two-axis spectra and individually minimized residuals."""
import csv,sys
from fractions import Fraction as Q
from itertools import product
if not __debug__: raise RuntimeError
a=Q(73,100)
def f(x): return max(Q(0),(1+x)**2-Q(3,2))
def cap(k):
    v=sorted(k)
    assert sum(v)>0
    for j in range(10):
        L=-sum(v[:j],Q(0))/(10-j)
        if L<=v[j]:
            out=[min(x,L)for x in k]
            assert sum(out)==0 and sum(x*x for x in out)/8< Q(75,8)
            return out
    raise AssertionError
def row(m):
    t=Q(m,40);c=(1-t*t)/(1+t*t);s=2*t/(1+t*t)
    u=max(Q(0),a-f(abs(c-s))/2)
    Ts=[];Cs=[]
    for v in product((-1,1),repeat=5):
        if v.count(-1)%2: continue
        x,y,*z=v
        T=[];k=[]
        for b in [c*x-s*y,s*x+c*y,*map(Q,z)]:
            for d in [b,-b]:
                k.append(f(d)-a)
                T.append(-a if d<=0 else a+2*u*(1 if d>1 else -1 if d<1 else 0))
        assert sum(T)==0 and all(i<=j for i,j in zip(T,k))
        Ts.append(T);Cs.append(cap(k))
    rows=list(zip(*Ts));assert all(sum(r)==0 for r in rows)
    G=[[sum(a*b for a,b in zip(i,j))for i in rows] for j in rows]
    e=64*u*u;o=32*(a*a+u*u)
    for i in range(10):
        for j in range(10):
            even=e/4*(1 if i//2==j//2 else -1) if max(i,j)<4 else 0
            odd=(o if i<4 else 32*a*a)/2*(1 if i==j else -1) if i//2==j//2 else 0
            assert G[i][j]==even+odd
    loss=sum((sum(r)/16)**2 for r in zip(*Cs))/8
    if m==0: assert not loss
    return m,c,s,u,max(e,o),loss
out=[('m','c','s','u','norm2','loss')]+[row(i)for i in range(41)]
if '--write' in sys.argv:
    with open('turns.csv','w')as h: csv.writer(h,lineterminator='\n').writerows(out)
with open('turns.csv')as h:assert list(csv.reader(h))==[list(map(str,row))for row in out]
assert row(Q(40,3))[-1]==15*a*a/128
print('41 exact lifts with centered columns and rows, entry bounds and Gram spectra')
print('3-4-5 separate projection loss',15*a*a/128,'sharp norm',8*a)
for N,d in [(10,8),(16,10)]:
    for n in range(2,N):
        b=-Q(d,n);c=b+d;T=Q(n*(n-1),d)
        assert c==b*b*T and b*b/(c-2*b)==Q(d,n)-Q(d,n+1)
print('All 22 deletion gains exact')
