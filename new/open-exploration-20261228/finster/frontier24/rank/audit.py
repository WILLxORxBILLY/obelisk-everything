"""Upper-rank pass by interval charts, and an independent Pauli-bit price."""
import csv
import sympy as s
from fractions import Fraction as Q
assert __debug__
z=s.Symbol('z')
for a,b,k in [(1,2,0),(2,s.Rational(29,8),1),(s.Rational(29,8),10,2)]:
 u=(a+b*z)/(1+z)
 G=u-1-s.Rational(3,320)*u
 q=[s.Rational(47,25)+s.Rational(36,25)*(u-1)**2,s.Rational(47,16)+s.Rational(9,16)*G**2,s.Rational(47,7)][k]
 f=1+2*u-u*u*(s.Rational(1,15)+8*s.Rational(1,160))-q
 assert all(t>0 for t in s.Poly(((1+z)**2*f).cancel(),z).all_coeffs())
print('three positive charts')
vertices=[0,1,2,7,11,15]
edges=[i^j for a,i in enumerate(vertices) for j in vertices[a+1:]]
def parity(i,j):
 return (((i&5)&(j>>1))^((j&5)&(i>>1))).bit_count()%2
assert len(set(edges))==15
C=[[207 if i==j else 7 if parity(i,j) else 243 for i in edges] for j in edges]
# Equal ray contributes 7/50 + 4, hence 207/50.
for k,row in enumerate(csv.DictReader(open('curve.csv')),1):
 d,x,s2,l,h,gap,r,L=map(Q,row.values())
 v=[(9999-10*k)*10]*3+[150*k]*2+[3]*10
 assert sum(v)==300000 and 1/x==Q(300000,sum(v[4:]))
 assert r==Q(300000**2,sum(t*t for t in v))
 assert L==Q(sum(a*b*y for a,line in zip(v,C) for b,y in zip(v,line)),50*300000**2)
 m=Q(sum(v[:3]),300000)
 assert s2==Q(sum(t*t for t in v[3:]),300000**2)
 assert m*m<l<h and (l-m*m-s2)**2<=4*m*m*s2<=(h-m*m-s2)**2
 assert l-m*m-s2>0
 assert 4*(l*29- Q(143,5))==50*gap
assert k==250
print('250 symplectic Pauli price tables and fractional selection certificates')
