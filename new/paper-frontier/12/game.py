"""Exact commissioning polytope and rational enclosures of the three-label optimum."""
from pathlib import Path
from fractions import Fraction as F
from math import comb
from itertools import product
from functools import lru_cache
import sys,json
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'11'))
from market import numerators,menu
from bisect import bisect_right
assert __debug__
M=numerators(6,16)
G=F(81,100)
# Merge 00 with 11 (or reflect the second branch).
planes=[(F(1),F(1),F(9,5)),(F(1),F(1,81),F(1)),(F(1,81),F(1),F(1))]
def audit():
    # For each plane the dual bound is the exact support of the commissioning channel.
    for a,b,v in planes:
        w=[a,F(1,9),F(1,9),b]
        assert sum(max(w[i]*9**(2-(i^j).bit_count()) for i in range(4))for j in range(4))==v*100
def assign(x,y,t):
    # rows noisy read 00 01 10 11, columns final verdict
    s=t/G; left=2*(1-s)
    a=max(F(0),min(left,(x-G)*F(100,9)))
    b=left-a
    r=max(0,(y-G-9*b/100)*100)
    z=max(0,(x-G-9*a/100)*100)
    assert 0<=r+z<=1 and 0<=s<=1
    A=[[1-r,0,0,r],[a/2,s,0,b/2],[a/2,0,s,b/2],[z,0,0,1-z]]
    for i,v in enumerate([x,t,t,y]):
        assert sum(A[j][i]*9**(2-(i^j).bit_count()) for j in range(4))>=100*v
    return A
def roc(p,q,n):
    # Descending likelihood. Vertical section is a concave polygon y(x).
    if not n or p==q:return [(F(0),F(1)),(F(1),F(0))]
    assert 0<p<1 and 0<q<1
    x,y=F(0),F(1)
    H=[(x,y)]
    for i in (range(n,-1,-1)if p>q else range(n+1)):
        x+=comb(n,i)*p**i*(1-p)**(n-i)
        y-=comb(n,i)*q**i*(1-q)**(n-i)
        H.append((x,y))
    assert H[-1]==(1,0)
    return H
def line(H,x):
    i=min(len(H)-1,bisect_right(H,(x,2)))
    (u,v),(s,t)=H[i-1:i+1]
    m=(t-v)/(s-u)
    return v+m*(x-u),m
def binary(H):
    u=F(0)
    for a,b in H[1:]:
        if a>=b:
            y,m=line(H,(a+u)/2)
            return (b-a*m)/(1-m),-m/(1-m)
        u=a
    raise AssertionError
def optimum(P,Q):
    # Minimize reciprocal cost. Any active support plane and active
    # channel provide a global supporting line, even at a corner.
    l,h=F(0),min(P[-1][0],Q[-1][0])
    for i in range(100):
        x=(l+h)/2
        y,m=min(line(P,x),line(Q,x))
        v,d=max(((a/x+b/y+F(2,9))/u,(-a/x**2-b*m/y**2)/u) for a,b,u in planes)
        lower=v+min(d*(l-x),d*(h-x))
        if lower>0 and 1/lower-1/v<F(1,10**18):break
        if d>0:h=x
        else:l=x
    else:raise AssertionError
    t=1/v
    A=assign(t/x,t/y,t)
    return t,1/lower,x,y,A
def extra(H):
    # Independent opposite-bank revisit, orient its output using the candidate diagonal.
    pairs=[((s-x)*p,(y-t)*(1-p))for (x,y),(s,t)in zip(H,H[1:])for p in (F(1,10),F(9,10))]
    out=[(F(0),F(1))]
    for a,b in sorted(pairs,key=lambda w:w[1]/w[0]):
        u,v=out[-1]
        out.append((u+a,v-b))
    assert out[-1]==(1,0)
    return out
def experiment(age,bits,n,detail=False,revisit=False,survival=F(1)):
    assert revisit or survival==1
    R=[]
    for j in (0,1):
        D,T=menu(M,age,bits,j)
        # single fixed address on each parity
        k=3 if age==2 else 2
        u,v=T.get((age+j,k),(D//2,D//2))
        R.append((F(u,D),F(v,D)))
    P,Q=[roc(*a,n) for a in R]
    f,prior=min((survival**r*a,b) for H,r in zip((P,Q),(8,6)) for a,b in [binary(H)])
    assert F(1,10)<=prior<=F(9,10)
    blind=G*f*(F(9,10)if revisit else F(1,2))
    if revisit:
        assert f<G*F(9,10)
        P,Q=map(extra,(P,Q))
        f,prior=min((survival**r*a,b) for H,r in zip((P,Q),(8,6)) for a,b in [binary(H)])
        assert F(1,10)<=prior<=F(9,10)
        def scaled(H,r):return [(x*survival**r,y*survival**r)for x,y in H]
        P,Q=scaled(P,8),scaled(Q,6)
        # Any nondiagonal two-cell coding has a collision with only
        # a walk observation (choose parity on the varying coordinate).
        assert min(binary(roc(*a,n))[0] for a in R)<G*f
        assert max(binary(roc(*a,n))[0] for a in R)<G*f
    cases=[optimum(P,Q),optimum(P,[(v,u)for u,v in reversed(Q)])]
    t,_,x,y,A=max(cases,key=lambda z:z[0])
    top=max(z[1]for z in cases)
    assert G*f<t<=top<=G+F(1,10**17)
    z=dict(revisit=revisit,age=age,bits=bits,n=n,endpoints=R,prior=prior,correct=f,
           lo=[0,blind,G*f,t,G],hi=[0,blind,G*f,top,G],
           orientation=cases.index(max(cases,key=lambda z:z[0])),c=[x,y])
    if detail:z.update(rule=A,both=[q[:2]for q in cases])
    return z
if __name__=='__main__':
    audit()
    print(json.dumps(experiment(2,0,16,True),default=str,indent=1))
