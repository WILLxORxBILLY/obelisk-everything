"""Directed Arb on the coefficient recursion. All signs and brackets are asserted."""
from flint import arb as A,ctx
from fractions import Fraction as R
from math import factorial
import csv, re
if not __debug__:raise RuntimeError
ctx.prec=368
# Rational supporting inequalities for the written proof.
for x,y in [('.81','5'),('1.4','4'),('1.8','6'),('2.4','11'),('1','2.6')]:
    v=R(x)*(2 if x=='.81' else 1)
    assert sum(v**i/factorial(i) for i in range(14))>R(y)
assert R('.81')*R('2.4')<2 and R(17,12)*5*R('2.4')/11<2
assert (R('.215')*64-R('.045')*64)/4==R(68,25)
assert R(14,3)*(4+R('1.8')**2)<34
for k in (-1,1):
    a=R(14,3)*R('.0625')
    b=-R(14,3)*R('.09')+R('.045')*k
    c=a-R('.17')*k
    assert a>0 and 4*a*c>b*b
print("Jensen, slope, Taylor thresholds and energy constants verified")
def deco(v):
    return A(v)
def vals(row):
    c=[deco(a)+deco(b)*A(2).sqrt() for a,b in re.findall(r'\(([-0-9/]+), ([-0-9/]+)\)',row[1])]
    assert len(c)==5
    return c
def eval_price(c,N):
    # The log-concave hull has nonincreasing consecutive slopes.
    stack=[0]
    for j in range(1,5):
        assert abs(c[j])>0
        while len(stack)>1:
            a,b=stack[-2:]
            d=abs(c[b])**(j-a)-abs(c[a])**(j-b)*abs(c[j])**(b-a)
            if d>0:break
            assert d<0
            stack.pop()
        stack.append(j)
    r=[]
    for a,b in zip(stack,stack[1:]):
        r.extend([abs(c[b]/c[a]).root(N*(b-a))]*(b-a))
    return A('.215')*sum(v*v for v in r)-A('.045')*sum(r)**2
def floor(x):
    q=int((10**16*x).mid().floor().unique_fmpz())-1
    return A(q)/10**16
def raw(x):
    q=int((10**16*x+A('.5')).mid().floor().unique_fmpz())
    return '%d.%016d'%divmod(q,10**16)
def lo(x):
    t=floor(x);assert t<x
    return raw(t)
def hi(x):
    t=floor(x)+A('3e-16');assert t>x
    return raw(t)
def transform(s,r):
    return (-1)**sum(a==b=='-' for a,b in zip(s,r))
src='../../survivors/fourier/'
rows=list(csv.reader(open(src+'example.csv')))[1:]
names=[r[0]for r in rows]
assert len(set(names))==16 and names[0]=='+++++'
steps=list(map(vals,rows))
with open('curve.csv','w')as f,open('modes.csv','w')as g:
    W=csv.writer(f,lineterminator='\n')
    W.writerow('depth N estimate_lo estimate_hi lower upper prior_hinge prior_self walsh_lower'.split())
    T=csv.writer(g,lineterminator='\n')
    T.writerow('depth sign estimate_lo estimate_hi walsh_lo walsh_hi'.split())
    for n in range(11):
        N=2**n
        if n>=3:
            price=[eval_price(c,N)for c in steps]
            Wals=[sum(transform(x,y)*v for y,v in zip(names,price))for x in names]
            for s,a,b in zip(names,price,Wals):
                assert a>0 and b>0
                T.writerow([n,s,lo(a),hi(a),lo(b),hi(b)])
            eta=1-A(34)/N**2
            estimate=Wals[0]/16
            lowest=eta*min(Wals[1:])
            assert lowest>0 and ((estimate*eta>A('.94'))==(n>=6))
            hinge=sum(int(r[-2])for r in rows)*A('1e-28')/16
            sole=sum(int(r[-1])for r in rows)*A('1e-28')/16
            W.writerow([n,N,lo(estimate),hi(estimate),lo(estimate*eta),hi(estimate/eta),lo(hinge),lo(sole),lo(lowest)])
        steps=[[1,2*b-a*a,b*b+2*e-2*a*d,2*b*e-d*d,e*e]for _,a,b,d,e in steps]
print('16 rows at 8 depths. All Walsh coefficients positive. First certification at depth 6.')
