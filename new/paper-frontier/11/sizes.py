"""Prove the minimum repeated-address budgets with integer enclosures."""
import sys,json,math
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from market import *
from scipy.stats import binom
R=10**36
def column(n,a,D,t):
    # Relative likelihood at mode is one. Outward ratios never exceed one.
    m=(n+1)*a//D
    less=equal=total=0
    for direction in [-1,1]:
        w=R
        k=m
        while w:
            if direction<0 or k!=m:
                total+=w
                if k<t:less+=w
                if k==t:equal+=w
            if direction<0:
                w=w*k*(D-a)//((n-k+1)*a)
            else:w=w*(n-k)*a//((k+1)*(D-a))
            k+=direction
    assert total>=R
    return F(less,total),F(equal,total)
def evaluate(n,a,b,D,t):
    # Guess high for count > t. Randomize at t to equalize errors.
    l,r=column(n,a,D,t)
    u,v=column(n,b,D,t)
    choice=(u+v+l+r-1)/(r+v)
    assert 0<=choice<=1
    e=u+v-choice*v
    assert e==1-l-r+choice*r
    radius=F(n*(n+1),R)
    return e-radius,e+radius,t,choice
def locate(n,a,b,D):
    lo,hi=0,n
    while lo<hi:
        k=(lo+hi)//2
        if binom.cdf(k,n,a/D)+binom.cdf(k,n,b/D)>=1:hi=k
        else:lo=k+1
    p,q=a/D,b/D
    v,w=binom.pmf(lo,n,p),binom.pmf(lo,n,q)
    e=binom.sf(lo,n,p)
    return e+v*(binom.cdf(lo,n,q)-e)/(v+w),lo
def certify(a,b,D,target):
    if a>b:a,b=b,a
    lo,hi=0,1
    while locate(hi,a,b,D)[0]>target:hi*=2
    while hi-lo>1:
        k=(hi+lo)//2
        if locate(k,a,b,D)[0]>target:lo=k
        else:hi=k
    z=evaluate(hi,a,b,D,locate(hi,a,b,D)[1])
    h=evaluate(lo,a,b,D,locate(lo,a,b,D)[1])
    assert z[1]<target<h[0]
    return dict(N=hi,threshold=z[2],highAtTie=str(z[3]),upper=float(z[1]),previousLower=float(h[0]))
def rootFloor(x):return math.isqrt(x*R**2)
def affinity(a,b,D):
    return F(rootFloor(a*b)+rootFloor((D-a)*(D-b)),D*R)
def power(a,n):
    # fixed point lower bound
    x=R*a.numerator//a.denominator
    v=R
    while n:
        if n&1:v=v*x//R
        x=x*x//R
        n//=2
    return F(v,R)
def report(bits):
    M=numerators(6,13);G=majority(3,F(1,10))*majority(5,F(1,10))
    target=1-F(2,3)/G
    scenarios=[]
    for i in range(2):
        D,T=menu(M,8,bits,i)
        a=min(affinity(x,y,D)for x,y in T.values())
        # Necessary mean TV for success at least 2/3 under a fair prior.
        tv=1-2*target
        lo,hi=0,1
        while power(a,hi)**2>1-tv**2:hi*=2
        while hi>lo+1:
            k=(lo+hi)//2
            if power(a,k)**2>1-tv**2:lo=k
            else:hi=k
        costs=[]
        for key,(x,y)in sorted(T.items()):
            rec=dict(address=list(key),information=float(2-2*affinity(x,y,D)))
            costs.append(rec)
        # Only certify direct repeated settings that have not been ruled out
        # by the single-setting affinity inequality at the incumbent budget.
        best=10**12
        for rec in sorted(costs,key=lambda v:-v['information']):
            x,y=T[tuple(rec['address'])]
            if power(affinity(x,y,D),best)**2>1-tv**2:
                rec['excludedThrough']=best
            else:
                rec.update(certify(x,y,D,target))
                best=min(best,rec['N'])
        scenarios.append(dict(best=best,universalLower=hi,costs=costs))
    return dict(G=str(G),target=str(target),scenarios=scenarios)
if __name__=='__main__':print(json.dumps({b:report(b) for b in (12,13,14)},indent=1))
