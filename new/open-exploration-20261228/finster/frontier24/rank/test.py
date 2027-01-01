from fractions import Fraction as Q
from math import comb,isqrt
import csv
import sympy as s
assert __debug__
m,r=s.symbols('m r')
H=[1,m]
for n in range(2,6):
 H.append((2*n*m*H[-1]-(n-1)*r*H[-2])/(n+1))
 A,B=4*n,4*n-8
 L=m**n-r*m**(n-2)*n*(n-1)/A
 if n>=4:L+=r**2*m**(n-4)*24*comb(n,4)/(A*(A+B))
 assert s.expand(H[n]-L*2**n/(n+1))==0
print('Fock polynomials matched degrees 2 through 5')
def q(u):return 1+2*u-Q(7,60)*u*u
def a(u):return Q(47,25)+Q(36,25)*(u-1)**2
def b(u):return Q(47,16)+Q(9,16)*(Q(317,320)*u-1)**2
for f,x,y in [(a,1,2),(b,2,Q(29,8)),(lambda x:Q(47,7),Q(29,8),10)]:
 assert min(q(x)-f(x),q(y)-f(y))>0
 print('quadratic',x,y,q(x)-f(x),q(y)-f(y))
def profile(d):
 return [(1-d-Q(1,10000))/3]*3+[d/2]*2+[Q(1,100000)]*10
with open('curve.csv','w') as f:
 w=csv.writer(f,lineterminator='\n')
 w.writerow(['d','delta4','tailSquared','bestSquaredLower','bestSquaredUpper','gapLower','effectiveRank','L'])
 for i in range(1,251):
    d=Q(i,1000);v=profile(d)
    assert sum(v)==1 and v==sorted(v,reverse=True)
    s0=sum(v[:3]);s2=sum(t*t for t in v[3:])
    assert v[2]**2>=s2
    b0=Q(isqrt(10**24*s2.numerator//s2.denominator),10**12)
    assert b0*b0<=s2<(b0+Q(1,10**12))**2
    upper=(s0+b0+Q(1,10**12))**2
    # Exact balanced signed Pauli law in the edge order, 1..5 the first star.
    edges=[(a,b) for a in range(6) for b in range(a+1,6)]
    assert len(edges)==15
    purity=sum(t*t for t in v)
    L=Q(7,50)+4*purity+Q(118,25)*sum(v[j]*v[k] for j,e in enumerate(edges) for k,z in enumerate(edges) if not set(e)&set(z))
    gap=4*(Q(1,125)-Q(29,50)*(1-(s0+b0)**2))
    w.writerow([d,1-sum(v[:4]),s2,(s0+b0)**2,upper,gap,1/purity,L])
    if i==20:
        assert 1-sum(v[:4])>Q(1,100) and gap>0
        print('full rank control at d=1/50',1-sum(v[:4]),L)
print('250 rational covariance spectra and prices')
