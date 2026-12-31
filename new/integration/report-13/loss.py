"""Rational verification of the cuts used in the two-unit theorem."""
from fractions import Fraction as F
from math import isqrt
def high(x):
    assert x>=0
    return F(1+isqrt(int(x*10**36)),10**18)
def low(x):return high(x)-F(1,10**18)
def reject(s,m,v):
    a=2-s*v
    assert 0<=a<=m-s
    left=m*low(v)
    right=high(s*(m-a))+high((m-s)*a)
    assert left>right
    print(s,m,v,'excluded by trace, gap above',int((left-right)*10**6),'millionths')
if __name__=='__main__':
    for s,m in [(1,6),(2,7),(3,6)]:reject(s,m,F(636,1000))
    reject(1,4,F(4,5))
    # At v=4/5 the two terms for s=2,m=4 are 6/sqrt(5), 2/sqrt(5).
    assert 5*2*(4-F(2,5))==36 and 5*2*F(2,5)==4 and 4*2==6+2
    reject(2,3,F(9,10))
    v=F(4,5)
    assert 2*v-(1-v)*3==1 and 2*(1-v)==F(2,5)
    v=F(22,25)
    f=v*low(v)-high((1-v*v)*(1-v))
    assert f>0 and f*f>2-2*v
    t=F(341,1000)
    assert 4*t*t*F(14,5)>(1+t*t)**2
    print('Long arm charge and parameter range checked')
