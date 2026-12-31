"""Exact paired inversion, origin cost and punctured-bank controls."""
from fractions import Fraction as Q
from itertools import product, combinations
from collections import Counter
if not __debug__:raise RuntimeError('assertions required')
def pair(u,v,t):
    n=u+v
    r=Q(u-v,n)
    x,y=1-Q(2*t,u),1-Q(2*t,v)
    l=1-Q(t,u)-Q(t,v)
    d=(u*x+v*y)/n
    U=1-(u*x*x+v*y*y)/n
    V=1-d*d-U
    gap=(u*(1-x*x)*x+v*(1-y*y)*y)/n-U*l
    assert gap==Q(t,n)*(x-y)**2
    assert (gap==0)==(r==0 or t==0)
    assert (x,y)==(l+r*(1-l),l-r*(1-l))
    assert U==(1-d)*(1+l)==(1-r*r)*(1-l*l)
    assert V==(r*(1-l))**2*(1-r*r)
    if t:
        assert U/(1-d)-1==l and (d-l)/(1-l)==r*r
        assert (x*x==y*y)==(l*r==0)
    assert (3+d)*U>=2*(1-d*d)
    if -1<d<1: assert U>V
    for i,j in ((1,0),(0,1),(1,-1)):
        assert u*i*i+v*j*j-(u*((i+j+x*(i-j))/2)**2+v*((i+j+y*(j-i))/2)**2)==n*U*Q((i-j)**2,4)
    return [str(z) for z in [d,U,l,1-l*l,x,y,gap]]
n=0
for u,v in product(range(1,21),repeat=2):
    for t in range(min(u,v)+1):
        pair(u,v,t);n+=1
print(n,'integer pairs including endpoints')
for a in [(2,1,1),(1,1,1),(512,512,256),(10,5,3)]:
    print(a,pair(*a))
def b(x,y):return (((x&85)<<1^(x&170)>>1)&y).bit_count()%2
def turn(a,x):return x^a if b(a,x) else x
def span(a):
    s={0}
    for x in a:s.update([u^x for u in s])
    return s
def closure(A,W):
    U=span(A)
    while True:
        Z=span(U|{a for a in W if any(b(a,u) for u in U)})
        if Z==U:return U
        U=Z
def counter(N,panel,a):
    h=sum(b(a,u)<<i for i,u in enumerate(panel))
    if not h or a in span(panel):return False
    M=Counter()
    d=len(panel);m=1<<(N-d-1)
    for x in range(1,1<<N):
        y=sum(b(u,x)<<i for i,u in enumerate(panel))
        M[y,b(x,a)]+=1
        assert sum(b(u,turn(a,x))<<i for i,u in enumerate(panel))==y^h*b(a,x)
    assert all(M[i,j]==m-(i==j==0) for i in range(1<<d) for j in range(2))
    assert pair(2*m,2*m-1,m)[3]==str(1-Q(1,4*(2*m-1)**2))
    return True
for N in [2,4,6]:
    print('nonstable basis tests',N,sum(counter(N,p,a) for d in range(1,N) for p in combinations([1<<i for i in range(N)],d)for a in range(1,1<<N)))
assert [len(closure([1],x)) for x in [(2,3),(2,6)]]==[4,8]
for a in [2,3,6]:
    assert Counter((b(x,1),b(turn(a,x),1),b(x,a))for x in range(1,16))==Counter((b(x,1),b(turn(2,x),1),b(x,2))for x in range(1,16))
print('Two nonstable commands with identical individual counts give closure dimensions 2 or 3')
buckets=Counter()
for k in range(1,9):
    for S in combinations(range(1,16),k):
        F=span(x^S[0] for x in S)
        if S[0] in F:continue
        q=sum(all(b(x,a)for x in S)for a in range(16))
        assert q*len(F)==8
        loss=Q(0)
        for a in range(16):
            pieces=[[x for x in S if b(x,a)==z]for z in (0,1)]
            m=Q(len(pieces[0])-len(pieces[1]),k)
            loss+=(1-m*m)*m*m
            for C in filter(bool,pieces):
                D=span(x^C[0] for x in C)
                assert len(D)*(1+(abs(m)!=1))<=len(F)
        assert (loss==0)==(k==len(F))
        buckets[k]+=1
print('All rank-four common-hit supports by size',dict(sorted(buckets.items())))
# Identical response marginals and joint laws with sign through two calls.
from collections import Counter
from itertools import combinations
def rows(masks):
    return Counter(tuple((q&u).bit_count()%2 for u in (1,*masks)) for q in range(512))
A,B=(2,4,6),(2,4,7)
for i in (1,2):
    for a,b in zip(combinations(A,i),combinations(B,i)):
        assert rows(a)==rows(b) and len(rows(a))==2**(i+1)
assert rows(A)!=rows(B)
assert all((x^y^z)==0 for h,x,y,z in rows(A))
assert all((x^y^z)==h for h,x,y,z in rows(B))
def losses(M):
    s=sorted(1-Q(2,i) for e in M for i in e)
    return s,sum(1-(1-Q(1,u)-Q(1,v))**2 for u,v in M)/2
a,b=losses([(2,2),(1,1)]),losses([(2,1),(2,1)])
assert a[0]==b[0] and a[1]==Q(1,2) and b[1]==Q(3,4)
print('Equal marginals, different triple. Equal signed laws, action losses',a[1],b[1])
print('PASS')
