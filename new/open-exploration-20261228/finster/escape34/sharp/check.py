"""Price dual, cap integral and clique bound. Only integer and rational comparisons."""
from fractions import Fraction as Q
from math import comb
from pathlib import Path
import sys
assert __debug__
b0,b1=Q(443082142639,10**12),Q(443082142640,10**12)
s0,s1=(1-b1)/2,(1-b0)/2
assert 7*(1-s0)**2>47*s0**2 and 7*(1-s1)**2<47*s1**2
a=Q(3,100)
L,U=Q(4,5)+Q(11,100)/s1,Q(4,5)+Q(11,100)/s0
lo,hi=Q(7,50),Q(32,75)
def d(s):return a+s*L
def D(s):return a+s*U
def floor(s,x):return d(s)*(s+b0)-D(s)**2/(4*x)-(x-lo)*(1-s)**2-Q(47,50)*s*s
def late(s):return d(s)*(s+b0-1)+hi-(hi-lo)*(1-s)**2-Q(47,50)*s*s
def strong(s):return d(s)*(s+b0)-D(s)**2/Q(12,5)-Q(47,50)*s*s
l,r,u=Q(18,100),Q(35,100),Q(89,100)
assert d(l)>=2*lo*(1-l) and D(r)<=2*hi*(1-r)
assert L>1 and L<Q(6,5)
assert d(u)>2*hi
assert 16*(1-u*u)**2 < Q(4,3)*(4-Q(8,5))*(2-Q(8,5))
assert Q(86,100)*Q(8,5)-Q(72,100)>Q(3,5)
for branch,i,j,f in [('low',0,l,lambda s:floor(s,lo)),('high',r,u,lambda s:floor(s,hi)),('small M',u,1,late),('large M',u,1,strong)]:
    x,y,z=f(Q(i)),f((i+j)/2),f(Q(j))
    m=min(x,z,2*y-(x+z)/2)
    assert m>Q(1,1000)
    print(branch,'all three Bernstein bounds above 1/1000')
# Middle at the true algebraic s0. Derivative zero and curvature >1.
assert 2*L-Q(4,5)>1
q=Q(33435584383,10**11)
q1=q+Q(2,10**11)
assert (1-q)**2>b1 and (1-q1)**2<b0 and q1<Q(34,100)
def val(b,q,k=1):return (1-b)*q**4/2-Q(4,5)*k*q**5+k*k*q**6/3
I=val(b1,q)
J=val(b0,q1)
assert Q(60288258,10**11)<I<J<Q(60288260,10**11)
terms=[comb(2*k+3,3) for k in range(5)]
def poly(h):return sum(c*h**(2*i) for i,c in enumerate(terms))
for n in range(66,80):
    l,h=Q(n,100),Q(n+1,100)
    assert val(b1,1,1-l)/2>J*poly(h)
for i,c in enumerate(terms):
    assert Q(3*c,(3+2*i)*(2*i+1)*2**i)==Q(i+1,2**i)
def weight(x):return sum(Q(i+1,2**i)*x**i for i in range(5 if x<=Q(16,25) else 3))
# Convex tangent to the payment polynomial. Check both endpoints.
x=Q(149,500)
slope=sum(Q(i*(i+1),2**i)*x**(i-1) for i in range(1,5))
for z in (0,Q(16,25)):
    assert 1028*I*(weight(x)+(z-x)*slope)>1+z-b0
assert 1027*J*weight(x)<1+x-b1
assert 1028*I*Q(1217,625)>Q(41,25)-b0 and 1028*I*Q(7,4)>1
assert 924*I>1-b0
print('Cap fourteen tail segments. Every split occupancy >1/1028, balanced >1/924')
print('1027 denominator rejected for this polynomial alone')
data=['x,lower_charge,reciprocal']
for i in range(401):
    x=Q(i,200);w=I*weight(x)/(1+x-b0)
    data.append(f'{x},{w},{1/w}')
z='\n'.join(data)+'\n'
if sys.argv[1:]==['--write']:Path('charge.csv').write_text(z)
assert Path('charge.csv').read_text()==z
