"""Bounds for quiet repair and independent exact channel accounting."""
from flint import arb as R, ctx
from fractions import Fraction as Q
from math import comb
from pathlib import Path
import json
ctx.prec=160

def F(s):return (s-s**3)*s.cosh()**2
def H(s):return F(s)*s.tanh()
def root(f,a,b):
    lo,hi=R(a),R(b)
    assert f(lo)>0 and f(hi)<0
    for _ in range(85):
        mid=(lo+hi)/2
        if f(mid)>0:lo=mid
        else:
            assert f(mid)<0
            hi=mid
    return lo.union(hi)

def repair():
    peak=root(lambda x:1/x-2*x/(1-x*x)+2/(2*x).tanh(),'.75','.76')
    critical=F(peak)/peak.tanh()**2
    assert R('1.34145870')<critical<R('1.34145871')
    s=root(lambda x:1-3*x*x+2*x.tanh()*(x-x**3),'.69','.70')
    assert F(s)/R('.78').tanh()**2<R('1.321')
    assert H(R('.72'))<H(R('.78'))
    assert R('.75591')<peak<R('.755911')
    for i in range(600):
        t=R(7200+i).union(R(7201+i))/10000
        w=t-t**3
        minusH2=(3*t-2*w)*(2*t).sinh()+2*(3*t*t-1)*(2*t).cosh()
        assert 5<minusH2<R('8.2') and 4/(2*t).sinh()>R('1.75')
        if i<360:assert (1-3*t*t)/w+2*t.tanh()>-1
    return dict(peak=float(peak),critical=float(critical),power=float(F(s)))

def channel():
    p=Q(71,100)
    assert (1+(R('.56')/R(2).sqrt()).erf())/2>R('.71')
    def fixed(n):return sum(comb(n,j)*p**j*(1-p)**(n-j) for j in range(n//2+1))
    assert fixed(13)>Q(1,20)>fixed(15)
    # Solve the discrete boundary-value problem by exact first differences.
    def walk(k):
        d=[Q(1)]
        for _ in range(2*k-1):d.append(d[-1]*(1-p)/p)
        prob=sum(d[k:])/sum(d)
        assert prob==Q(29**k,29**k+71**k)
        return [k,float(prob),float(k*(1-2*prob)/(2*p-1)),float(k/(2*p-1))]
    trials=json.loads(Path('cascade.json').read_text())
    for _,_,_,s,b in trials['gates']:
        d=0
        for x in s:
            assert abs(d)<10
            d+=2*int(x)-1
        assert d==20*b-10
    return dict(fixed=[[n,float(fixed(n))] for n in range(1,82,2)],
                sequential=[walk(k) for k in range(1,17)],
                initial_errors=sum(int(s[0])!=b for _,_,_,s,b in trials['gates']),
                tap_errors=sum(s.count(str(1-b)) for _,_,_,s,b in trials['gates']))

if __name__=='__main__':print(json.dumps(dict(repair=repair(),channel=channel()),indent=2))
