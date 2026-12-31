"""Directed rational lower endpoints on the 11-point example. Each row enclosed within 10^-13 upward."""
import csv,io,sys
from pathlib import Path
from fractions import Fraction as F
from math import isqrt
if not __debug__:raise RuntimeError()
def root(x):
    n=10**18
    r=F(isqrt(x*n*n//1),n)
    assert r*r<=x<(r+F(1,n))**2
    return r
def down(x):
    n=10**14
    return F(x*n//1,n)
def decimal(q):
    n=10**14
    return str(q//1)+'.'+str(int(q*n)%n).zfill(14)
out=io.StringIO()
w=csv.writer(out,lineterminator='\n')
w.writerow(['p','s','t','L','rank_min_bound'])
e=F(1,10**18)
for j in range(1,41):
    p=F(j,100);r=root(F(2));b=r-1
    ss=lambda y:8+(6+6*y)*p*p+p**4/4
    sx=lambda y:(2*y-p*p/2)**2
    ts=(3+p*p/2)**2;tx=(3-p*p/2)**2
    so=lambda y:(y*p)**2/2
    u=1+p/2
    a=root(1-(b+e)*p);h=root(1-b*p)+e
    sc=lambda y,z:(p*p+4*p*(1-y))/8+(u-z)**2/4
    assert 0<p<4*(1-b-e) and 0<a<h<1
    tl=F(153,100)+(ts+tx)/200+(1+2*(u+a)**2)/50
    th=F(153,100)+(ts+tx)/200+(1+2*(u+h)**2)/50
    sl=F(72,100)+(ss(r)+sx(r)+4*so(b)+32*sc(b+e,h))/200
    sh=F(72,100)+(ss(r+e)+sx(r+e)+4*so(b+e)+32*sc(b,a))/200
    assert ss(r)-sx(r+e)>p*p
    assert ss(r)+sx(r)-(so(b+e)**2+8*sc(b,a)**2)/4>10
    for l,v in [(sl,sh),(tl,th),((43*sl+7*tl)/50,(43*sh+7*th)/50)]:
        assert down(l)<=l<=v<down(l)+F(1,10**13)
    assert (43*sl+7*tl)/50>F(47,50)
    w.writerow([decimal(u) for u in (p,sl,tl,(43*sl+7*tl)/50,p**2)])
if '--write' in sys.argv:Path('fixture.csv').write_text(out.getvalue())
assert Path('fixture.csv').read_text()==out.getvalue()
print('40 rational p, both Schur pivots positive. Every price enclosure lies above 47/50.')
