"""Independent endpoint and prior checks. Integers and rational arithmetic only."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from pathlib import Path
from math import comb,isqrt
import runpy,sys
if not __debug__: raise RuntimeError("Enable assertions")
root=Path(__file__).resolve().parent
tools=runpy.run_path(str(root/'words.py'))
data,rows,raw=(tools[k] for k in ('data','rows','raw'))
print('Python',sys.version.split()[0])
# Compare against the packet incidence search, including every sign reversal.
cls=data['classification']
flat=Counter({(0,b,0,0,0):sum(v==(0,b) for v in cls.values()) for b in range(2)})
assert flat=={(0,0,0,0,0):269,(0,1,0,0,0):17}
assert sum(c for c,b in cls.values())==1
law=Counter(raw(w) for w in range(4096))
assert sorted(law+flat)==rows
for w in range(4096):
    c,b,n,h,W=raw(w)
    for j in range(12):
        f=raw(w^(1<<j))
        assert W-f[-1]==2*(1-2*(w>>j&1))
        assert (W//2 ^ f[-1]//2)&1
        if j>=9: assert f[:4]==(c,b,n,1-h)
print(len(cls),'histories, 4096 sign words,',4096*12,'flips,',len(rows),'support tuples')
# Phase norms at pi/4 by Gaussian integer arithmetic.
def measurements(ww):
    assert sum(ww)==sum(W*W for W in ww)-12*len(ww)==0
    X=[(-1)**(W//2%2) for W in ww]
    assert sum(X)==sum(a*b for a,b in zip(X,ww))==0
    parts=Counter(W//2%4 for W in ww)
    a,b=parts[0]-parts[2],parts[1]-parts[3]
    return F(a*a+b*b,len(ww)**2)
ww=[raw(w)[-1] for w in range(4096)]
assert measurements(ww)==F(1,4096)
for v in product([0,1],repeat=3):
    fibre=[W for w,W in enumerate(ww) if data['view'](w)==v]
    assert len(fibre)==512 and measurements(fibre)==F(1,512)
    assert set(fibre)=={12-2*i for i in range(sum(v),sum(v)+10)}
print('pi/4 phase mean square before and after the split',F(1,4096),F(1,512))
# Raw moments and top sign mode in all 4-glide blocks through k=24.
for k in range(4,25,4):
    for j in range(k+1):
        mixed=sum((-1)**i*comb(k,i)*(k-2*i)**j for i in range(k+1))
        assert (mixed==0)==(j<k)
print('Six packets through 24 glides, all lower powers orthogonal, top power nonzero')
# Trit moments versus actual geometric crossing of independent signed inputs.
p,q=data['p'],data['q']
assert tuple(p)==(1,0,0) and tuple(q)==(F(20,21),F(5,21),F(-4,21))
for price in (1,512,4096):
    N=286*price+4096
    d,u=F(252*price,N),F(4096,N)
    t=d*d+u
    print('price per flat',price,'d U t',d,u,t,'64U-3t^2',64*u-3*t*t)
    assert (64*u==3*t*t)==(price==512)
    if price==512:
        assert (d,u,t)==(F(6,7),F(4,147),F(16,21))
        assert d*u==F(8,343) and 294**2*u==28**2*3
        assert u/(1-d*d)==F(4,39)

def moments(law):
    d,q,b=[sum(p*x**j for p,x in law) for j in (1,2,3)]
    u=1-q
    spread=sum(p*(x*x-q)**2 for p,x in law)
    if b==d*q:
        assert spread<=u*(q-d*d)
        assert (spread==0)==all(x*x==q for p,x in law)
        assert (spread==u*(q-d*d))==all(abs(x)==1 or x==d for p,x in law)
    return d,q,b-d*q,spread

for cubic in (0,1):
    biases=[F(sum((-1)**((x&y).bit_count()^(cubic*(y==7))) for y in range(8)),8) for x in range(8)]
    M=moments([(F(1,8),x) for x in biases])
    assert M[:2]==(F(1,8),F(1,8)) and sum(abs(x)<1 for x in biases)==7+cubic
    print('Twins cubic',cubic,'d q skew spread',*M)
assert moments([(F(1,2),F(x)) for x in (0,1)])==(F(1,2),F(1,2),F(1,4),F(1,4))
# Three exact readings with same d,U and increasing spread, all rational.
for k in (0,1,2):
    p=F(k,2)
    a=[((1-p)/2,m) for m in [F(3,5),F(-3,5)]]+[(F(9,50)*p,F(m)) for m in (1,-1)]+[(F(16,25)*p,F(0))]
    M=moments([(w,m) for w,m in a if w])
    assert M==(0,F(9,25),0,F(144,625)*p)
    print('Exact compression d q skew spread',*M)

# Bound the maximum third power sum in n slots, sum 3 and square sum 1.
# Extremizer has n-1 equal small entries and a single large entry.
for n in (42,43):
    r=(n-1)*(n-9)
    k=isqrt(r*10**24)
    lo,hi=[(3+F(j,10**12))/n for j in (k,k+1)]
    # B^3 + (3-B)^3/(n-1)^2 increases above 3/n.
    def cube(B):return B**3+(3-B)**3/(n-1)**2
    assert 3<F(n)*lo and hi<1
    if n==42:assert cube(hi)<F(6,7)
    else:assert cube(lo)>F(6,7)
    print(n,'slots, signed gap bounds scaled by 10^6',*[int((cube(b)-F(6,7))*10**6) for b in (lo,hi)])


# Return-only test on two laws with identical single-index observations.
def audit(xs):
    p=F(1,len(xs))
    d=sum(xs)*p
    q=sum(x*x for x in xs)*p
    u=1-q
    M=(1-q+d*d)/2
    r=[F(1,2)-(x*x-2*d*x+q)/4 for x in xs]
    z=[(1-x*x)*u/4 for x in xs]
    g=sum(p*p*z[i]*z[j]*(F(1,2)-(x-y)**2/4-r[i]-r[j]+M)
        for i,x in enumerate(xs) for j,y in enumerate(xs))
    skew=sum(p*x**3 for x in xs)-d*q
    assert g==u*u*skew**2/32
    assert all(u*(a-M)-(b-u*u/4)==u*d*(x-d)/2 for x,a,b in zip(xs,r,z))
    print('Return-only audit. d, skew, Gamma',d,skew,g)
    return (r,z),g
first,g=audit([F(i,2) for i in (1,-1,1,-1,2,-2)])
second,h=audit([F(i,2) for i in (1,1,1,1,-2,-2)])
assert first==second and g==0 and h>0
assert audit([F(1)]*269+[F(-1)]*17+[F(0)]*8)[1]>0
print('PASS')
