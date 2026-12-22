"""Normalized spacetime delay law of a light pulse, exact finite tests."""
from fractions import Fraction as F

def boost(point,s=1):
    t,x,y,z=point
    return ((5*t+s*3*x)/4,(5*x+s*3*t)/4,y,z)

def pushed(mu,s=1):
    return {boost(a,s):v for a,v in mu.items()}

def distance(a,b):
    return sum(abs(a.get(q,0)-b.get(q,0)) for q in set(a)|set(b))/2

def test(mu,name,blank=True):
    assert sum(mu.values())==1 and all(v>0 for v in mu.values())
    assert all(0<=t<=1 and t*t>=x*x+y*y+z*z for t,x,y,z in mu)
    early=sum((v for q,v in mu.items() if q[0]<=F(1,2)),F(0))
    if blank: assert early<=F(1,4)
    d=distance(mu,pushed(mu))
    assert pushed(pushed(mu),-1)==mu
    tails=[]
    for s in (1,-1):
        y=pushed(mu,s)
        z=pushed(y,s)
        assert all(boost(boost(q,s),s)[0]==(17*q[0]+s*15*q[1])/8 for q in mu)
        assert distance(mu,y)==d and distance(y,z)==d
        mass=sum((v for q,v in z.items() if q[0]>1),F(0))
        assert mass<=distance(mu,z)<=2*d
        tails.append(mass)
    assert 1-early<=sum(tails)<=4*d
    if blank: assert d>=F(3,16)
    print(name,'early',early,'outside after two boosts',*tails,'split distance',d)
    return d

if __name__=='__main__':
    if not __debug__: raise RuntimeError('Enable assertions')
    p=tuple(map(F,(1,1,0,0)))
    assert boost(p)==tuple(2*q for q in p)
    for v in (1,-1,0):
        for m in (4,16):
            mu={(F(j,m),F(v*j,m),F(0),F(0)):F(2*j-1,m*m) for j in range(1,m+1)}
            test(mu,f'v={v}, m={m}')
    # Four consecutive points of the same boost orbit with a transverse offset.
    q=(F(1),F(-7,9),F(1,3),F(0))
    points=[q]
    for i in range(3): points.append(boost(points[-1]))
    assert [q[0] for q in points]==[1,F(2,3),F(2,3),1]
    assert test({q:F(1,4) for q in points},'transverse orbit')==F(1,4)
    # The bound uses only the half-window cap. Saturating this relaxed problem
    # with a mass at zero violates the stronger all-ages quadratic constraint.
    origin=(F(0),)*4
    mu={q:F(3,16) for q in points}
    mu[origin]=F(1,4)
    assert test(mu,'half-window cap only')==F(3,16)
    assert test({origin:F(1)},'instantaneous',False)==0
