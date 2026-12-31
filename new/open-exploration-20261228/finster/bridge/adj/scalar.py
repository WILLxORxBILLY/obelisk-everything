"""Exact scalar Bernstein checks. All decimals parsed as rationals."""
from flint import fmpq as F, fmpq_poly as Poly
from math import comb
import csv
if not __debug__:raise SystemExit('assertions required')
def q(s):return F(int(s.replace('.','')),10**len(s.split('.')[1]))
x=Poly([0,1])
def pos(p,a,b):
    f=p(Poly([a,b-a]))
    n=f.degree()
    if min(sum(f[j]*comb(n-j,i-j) for j in range(i+1)) for i in range(n+1))>0:return 1
    assert f(0)>0 and f(1)>0 and f(F(1,2))>0,(p,a,b)
    return pos(p,a,(a+b)/2)+pos(p,(a+b)/2,b)
dmax=F(9,1150)
def secants():
    h=q('.03986')-q('.33')*x
    for s in [q('.199649')-q('.8265')*x-q('1.8')*x**2,q('.19964')-q('.843')*x]:
        assert pos(s,0,dmax) and pos(h-s*s,0,dmax)
    # H_X > 0 by the p=0, q=R-1 endpoint or q=0.
    assert pos(20+12*x*x+(6-2*x)*(x-1)**2,1,10)
    assert q('.01875')*q('1.8')-q('.00838')>q('1.8')**2*dmax
    P=4*q('.195')**2+F(5,33)+20*q('.18')**2+q('.01818')
    # norm case v=x
    w=1+x*x; H=8+12*w-2*x*(x-1)**2
    a=q('.226')
    X=q('1.56')*(q('.19964')*w-q('.843')*q('.0225'))+(q('.02')*(8+2*w)-P-q('.9403')+a*a/20)*w
    Y=q('.054')*H*x-(a/20)**2*w*(x+1)**2/q('.108')
    m=q('1.369');assert m*m<F(15,8)
    assert pos(q('.05')*(x+1)**2-q('.108')*x,m,10)
    assert pos(Y,m,6) and pos(Y*Y*w-X*X*x*x,m,6)
    assert pos(X,6,10) and pos(X*x*x+Y*w,6,10)
    assert q('1.56')*q('.192')+q('.02')*208-P>q('.9403')+a*98/10
    assert q('.19964')-q('.843')*dmax>q('.192')
secants()
print('High-mark norm branch, both secants, H sign and infinite tail passed.')
A=q('.03986');B=q('.0066');C=q('.01818')
lo=q('8.29468');hi=q('8.29469');T=q('.4234')
t=q('.8')
# extremum isolation of lambda
e=lambda z:256*(A*z-C-q('.004625')*z*z)/z**4
p=2*q('.004625')*x*x-3*A*x+4*C
l=q('.63');r=q('.65')
for j in range(60):
    m=(l+r)/2
    if p(m)>0:l=m
    else:r=m
assert p(l)>0>p(r)
assert lo<e(l) and 256*(A*r-C-q('.004625')*l*l)/l**4<hi
assert F(1,4)*t*t < 2*(2*(q('.43')-q('.017'))-3*q('.011')*t)/hi
print('Sharp small-product multiplier strictly in',lo,hi)
def tests(a,b,d,w,high=False):
    assert b<=q('.017') and d<=q('.011') and b>=B
    f=(q('.17')-b-d*x)*x*x-a*x+w
    alpha=q('.43')-b-2*d*x
    assert pos(f-alpha*x*x/3-d*x**3/27,0,t)
    if not high:
        assert pos((q('.00875')-F(5,8)*b-F(5,16)*d*x)*x*x-a*x+w+lo*x**4/256,0,t)
    # large s
    assert pos((q('.0625')-F(3,4)*b-d*x/2)*x*x-a*x+w-T*T/lo,t,4)
    assert q('.125')*4-F(3,2)*b*4-F(3,2)*d*16-a>0
for i,m,a,b,d,w in list(csv.reader(open('marks.csv')))[1:]:
    M=F(m)+F(1,20);a,b,d,w=map(F,(a,b,d,w))
    tests(a*a,b*b,d*d,w)
    u=(q('.0625')-F(3,4)*b*b-d*d*M/2)*M*M-a*a*M
    assert min(u/2,F(3,2)*u)+w>T*T/lo
    assert a<=q('.27') and b<=q('.129') and d*d*M<=q('.094')
for d in (0,dmax):tests(A-q('.33')*d,B,d,C,True)
assert q('.33')-F(5,16)*t*t>0
assert q('.0625')-F(3,4)*q('.129')*q('.08125')-q('.092')/2>q('.0085')
assert q('.0085')*8*8-q('.27')*q('.2')*8>T*T/lo
print('Both corners and large-product thresholds on all marks passed.')
a=q('.226');h=q('1.875')
assert hi*a<h and T<h*a
g=q('.043');v=q('.006');b=q('.0097')
assert q('.0003')+T*g*(1/(20*h)-g)>0
assert q('.0003')>hi*v*v
assert q('.0003')+b/20>hi*b*b
assert q('.14')*g*157>q('.94')
print('First and second determinant cutoffs passed.')
assert q('.094')*q('.09')<q('.092')**2
