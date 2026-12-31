"""Independent count, homogeneous cluster surrogate and compression checks."""
import csv, math
from math import prod
from fractions import Fraction as Q
from itertools import combinations
if not __debug__:raise RuntimeError
J=sum(math.comb(14+k,14)*(2 if k<5 else 1) for k in range(6))
assert J==19380
seen=set()
for row in csv.DictReader(open('budgets.csv')):
    h,n,b,s,u=map(int,[row[i] for i in ['h','n','regular','multiple','isolated']])
    assert h>=16 and h not in seen
    seen.add(h)
    assert n==2*(b+s+J*u)
    assert b==3*6*101*(10**10)**12*h**54
    assert s==6*6*10*5*5*h**(6+4)*h**60
    assert u==6*6*5*10**12*(10**4*h**5)**12*h**10
    e=Q(row['error'])
    assert e*n*h**12==12000*J and e*752==7*Q(row['saving'])
    prev=Q(row['previous'])
    import math
    t=math.isqrt(int(Q(59400,n)/prev))
    assert prev*t*t*n==59400 and t**12<=n//(1212*192**12+6)<(t+1)**12
assert len(seen)==20
print('Independent support and error budgets passed at all 20 sizes.')
# Check every possible pattern of two constrained magnitudes for the bin count
count=0
for i in combinations(range(4),2):
 for j in combinations(range(5),2):
    if i==j:continue
    edges=[i,j]
    groups=[{k} for k in range(5)]
    for a,b in edges:
        u,v=[next(x for x in groups if t in x) for t in (a,b)]
        assert u!=v
        groups.remove(u);groups.remove(v);groups.append(u|v)
    if any({0,4}<=x for x in groups):continue
    assert sum(not ({0,4}&x) for x in groups)==1
    count+=1
print('Secondary bin forests checked:',count,'viable edge patterns.')
# Product of matched +/- blocks. Exact diagonal second block and the real/complex
# transition, with exact rational interval for sqrt in a 2-by-2 product.
def checkblock(a,b,c,s):
    t=(a*a+b*b)*c*c-2*a*b*s*s
    p=a*b
    # t is the trace, p^2 is the determinant
    assert -2*p<=t<=2*p+(a-b)**2
    if t>2*p:
        dd=t*t-4*p*p
        actual=Q('.215')*(dd+2*p*p+1+16)-Q('.045')*(t+5)**2
        surrogate=Q('.215')*(2*p*p+1+16)-Q('.045')*(2*p+5)**2
        assert abs(actual-surrogate)<=100*(a-b)**2
        return 'real'
    return 'complex' if t<2*p else 'contact'
modes=set()
for j in range(1,21):
 h=2**(j+3)
 g=Q(1,h**6)
 for u in (Q(0),g/10,g,Q(1)):
    c=(1-u*u)/(1+u*u);s=2*u/(1+u*u)
    assert c*c+s*s==1
    for b in (1,1-g):modes.add(checkblock(1,b,c,s))
assert modes=={'real','contact','complex'}
print('160 unscaled block controls include the transition and both branches.')
# A nontrivial cubature split with equal first five moments
import math
def integ(p,f):return sum(q*f(x) for x,q in p)
p=[[(Q(i,6),Q(math.comb(6,i),32)) for i in range(j,7,2)]for j in range(2)]
for k in range(6):
    assert integ(p[0],lambda x:x**k)==integ(p[1],lambda x:x**k)
for i in range(12):
 for j in range(12-i):
    def delta(k):return integ(p[0],lambda t:t**k)-integ(p[1],lambda t:t**k)
    assert delta(i)*delta(j)==0
def bil(i,j):return integ(p[i],lambda x:integ(p[j],lambda y:(1+x+y)**11+Q(1,3)*(x*y)**6))
d=(bil(0,0)+bil(1,1))/2-bil(0,1)
assert 0<d<Q(2,3)
print('Five matching degrees cancel every joint monomial through eleven. Strict residual passed.')
