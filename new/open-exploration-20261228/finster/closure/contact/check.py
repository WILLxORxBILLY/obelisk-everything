"""Report 56. Rational scalar margins, counts, inverse formulas, Walsh blocks."""
from fractions import Fraction as R
from itertools import combinations,product
from math import prod
import sympy as s
if not __debug__: raise RuntimeError('requires assertions')
Q=lambda n:R(str(n))
a,b=Q(2.4),Q(2.6)
r=Q(.0001)
w=r/a
n=Q(.00011)
assert n>=r+50*r*r
assert (a-2-r)/b>=Q(.15)
# Exact upper bound m = sqrt((1-1/a)(1-1/b))-(1-e)/sqrt(ab),
# monotone in both a and b.
assert (b-2+r)/b<=Q(.25)
assert R(15,16)-w*w>2*Q(.68)**2
assert Q(.25)/Q(.68)<Q(.37)
assert R(15,16)-w*w*(1+Q(.37)**2)>Q(.968)**2
assert Q(.25)/Q(.968)<Q(.26)
assert Q(2.02)+Q(.26)**2*w<Q(.968)**2*Q(2.16)
assert Q(.25)-Q(.15)**2+Q(.52)*w+Q(1.07)*w*w<Q(.968)**2*Q(.245)
assert 1-Q(.866)**2>Q(.245) and Q(2.16)/Q(.866)<Q(2.5)
assert (1-Q(.968)**2)*(1-(Q(2.5)*w)**2)>Q(.245)**2
assert Q(2.16)/Q(.968)<Q(2.24)
assert Q(2.24)**2+Q(.26)**2+1<Q(2.5)**2
assert Q(.7)-3*(Q(2.5)*w)**2>Q(.69)
assert 3*Q(3.5)**2<Q(.69)*Q(7.4)**2
assert b*Q(7.4)**2/a**2<25
assert b*(10*Q(2.5)**2+5*Q(7.4)**2)/a**2<160
print("star construction and transverse bounds passed")
assert Q(3.5)+16*n/(Q(.75)-4*n)<Q(3.51)
assert (1+6*n)*(1-Q(3.51)*n)>(1+n)**2
assert 3+24*n+R(2,4)*(12*n)**2<Q(1.74)**2
assert Q(2.237)**2>5
assert 1+2*Q(2.237)*Q(1.74)+Q(2.5)*n+5*(Q(1.74)+Q(2.237)*n/2)**2/(1-Q(2.5)*n)<24
assert 4-(Q(2.5)**2+30*n+144*n*n)/3-24*n>Q(1.9)
assert 4+Q(1.9)-Q(33.75)*n-20*n-24*n>5
assert 2*(6+2*Q(3.51))<27
assert 60+Q(8.5)*Q(2.5)+156*n<96
assert 96/(1-576*n/3)<101
u,v,t,y,D=s.symbols('u v t y D')
one=s.ones(5,1)
K=2*s.eye(5)-one*one.T
A,B,C=[s.eye(5)[:,j] for j in range(3)]
x=-one-2*(A+B)+u*A+D*B
z=-one-2*(A+C)+y*A+t*C
def eq(a,b):assert not s.expand(a-b)
eq(-u*y/2+(u+D)*(y+t)/6,((D-2*u)*y+(u+D)*t)/6)
eq((K.inv()*x).dot(K.inv()*x),3-u-D+(u*u+D*D)/4-(u+D)**2/36)
eq(1-x.dot(K.inv()*x),4-(u*u+D*D-u*D)/3)
eq(-1-x.dot(K.inv()*z),4-D-t-u*y/2+(u+D)*(y+t)/6)
print('octet, clique inversion and maximum inequality passed')
signs=[u for u in product((-1,1),repeat=5) if prod(u)==1]
dot=lambda u,v:sum(a*b for a,b in zip(u,v))
op=lambda u:{v for v in signs if dot(u,v)==-3}
near=lambda u:{v for v in signs if dot(u,v)==1}
assert len(signs)==16
for i in signs:
    assert len(near(i))==10 and len(op(i))==5
    for j in op(i):
        companions=set()
        for A in op(i)-{j}:
            candidates=op(A)&op(j)-{i}
            assert len(candidates)==1
            o=next(iter(candidates))
            assert len(near(i)&near(o)&op(A))==3
            for k in near(i)&near(o)&op(A):companions.add(frozenset([k,A]))
        assert len(companions)==12
    for j in near(i):
        assert len(near(i)&near(j))==6
for u in [(),(0,),(0,1)]:
    f=lambda i:set(range(5))-{i}
    cols=[i for i in range(5) if len(set(u)&f(i))%2==0]
    rows=[tuple(j) for j in combinations(range(5),2) if len(set(u)^set(j)) in (2,3)]
    W=s.Matrix([[1 if i not in j else -1 for i in cols] for j in rows])
    assert W.T*W==([12,6,8][len(u)]*s.eye(len(cols))-(2 if len(u)!=1 else 0)*s.ones(len(cols)))
print("80 oriented opposite choices with 12 companions each, Walsh compression passed")
assert (5*101+10)*n+160*r*r<Q(.06)
assert Q(.06)/Q(7.94)<Q(.008)
assert 8*(1+4*Q(.008))**2<9
assert Q(3.163)**2>10 and Q(3.163)**2*(2+Q(.016)**2)<Q(4.58)**2
assert Q(4.6)**2/Q(7.94)<3
assert ((b-a)/Q(2.44))**2/4<Q(.0018)
assert Q(.95)*Q(1.4)/Q(.51)+1>Q(3.607)
assert 19*(Q(4.6)/16)**2/Q(.51)+R(163,32)<Q(8.2)
assert Q(.948)**2*Q(6.4)/Q(2.4)<Q(2.397)
assert Q(.67)*Q(3.607)-Q(2.397)>Q(.015)
assert Q(.67)*Q(8.2)<Q(5.5)
assert (Q(.8744)-Q(.14)*Q(1.6)**2-Q(.00032))/Q(10.4)>Q(.049)
assert 2*Q(.049)**2*Q(1.4)>Q(.0067)
for e,d in [(0,1),(1,1),(-1,1),(1,0),(-1,0)]:
    assert Q(.0067)*(max(0,e+d)+max(0,e-d))-Q(.8375)*e/80>=Q(.0014)*(abs(e)+d)
x=Q(1.486)
assert (1+x)/4+Q(.14)*x*x+2*Q(9.944)*x/(Q(9.944)+x)/256>Q(.94)
print('spectral, variance, radial, probability and hinge bounds passed')
assert b*Q(2.5)**2/a**2<Q(1.68)**2 and b*Q(1.68)**2<Q(2.72)**2
assert 10*Q(3.72)**2<Q(11.88)*12
assert Q(1.265)**2>Q(1.6) and Q(1.183)**2<Q(1.4)
assert 10*(2*r)**2+5*Q(.023)**2<Q(.052)**2
assert (Q(.052)+4*Q(.082)*Q(.041)+13*r*4*r)**2/Q(5.25)+12*r*r<Q(.04)**2
assert 10*(Q(.082)*Q(1.37)+Q(.02)+Q(.000169))**2<Q(.43)**2
p=Q(5.34)-2*Q(.43)**2
assert 2/p<Q(.41) and Q(5.34)*12/p<13
assert Q(3.6)+Q(.07)*4*b<Q(4.33)
assert Q(.941)-Q(.14)*Q(1.4)**2<Q(9.59)*Q(.07)
assert Q(4.33)*13*(Q(.07)+2*Q(.07)**2)<Q(4.5)
print('cloud and independent diagonal bounds passed')
