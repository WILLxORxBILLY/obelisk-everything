import json, csv, sympy as S, numpy as np
from fractions import Fraction as Q
from math import comb,lcm
from functools import lru_cache
if not __debug__:raise RuntimeError('run with assertions')
x,y,z=S.symbols('x y z')
s=x*x;t=y*y
U=[S.Matrix([[S.Rational(u) for u in row] for row in m]) for m in json.load(open('kernel.json'))]
assert len(U)==5
for u in U:assert u==u.T and all(u[:i,:i].det()>0 for i in range(1,u.rows+1))
def basis(a,k,side):
 b=[(2*a-Q('.9'))**i for i in range(6)]
 if k==5:b=[g*(a-Q('.4'))*3 for g in b[:5]]
 if k==4:b=[g*(a-Q('.4'))*(a-Q('.5'))*8 for g in b[:4]]
 return (1-Q(6,10**7)*int(side==0))*S.Matrix(b+[(Q('2.5')*(Q('.3969')-a))**i*int(side==0) for i in (2,3,4)])
@lru_cache(None)
def blocks(i,j):
 return [(basis(s,k,i).T*u*basis(t,k,j))[0].expand() for k,u in zip([1,2,3,5,4],U)]
H=s+t-1+z*z+2*x*y*z
E=Q('.14')-Q('.14')*(s+t)-Q('.8')*s*t
R=Q('.0002')*((s-t)**2+(s-Q('.4'))**2*(s-Q('.5'))**2+(t-Q('.4'))**2*(t-Q('.5'))**2)
rho=Q('.96')
cuts=[(-1,-1,0),(-1,Q('-.6'),Q('.6')),(Q('-.6'),0,0),(0,Q('.2'),0),(Q('.2'),Q('.9'),Q('.6')),(Q('.9'),1,0)]
cuts.extend([(-1,Q("-.6"),0),(Q(".2"),Q(".9"),0)])
T=Q(63245553203,10**11)
regions=[(Q(0),Q(".63")),(Q(".63"),Q(1))]
def functions(i,j,k):
 lo,hi,b=cuts[k]
 a,u,c,r,l=blocks(i,j)
 K=(a*z+c*(7*z**3-3*z)/4+r*(33*z**5-30*z**3+5*z)/8)*(1-b)+(u*(5*z*z-1)/4+l*(21*z**4-14*z*z+1)/8)*(1+b)
 F=(1+b)*(E-R)-K+({6:Q(".05"),7:Q(".075")}.get(k,0))
 Z=(1+z if hi<=0 else 1-z)**2
 v=K.diff(z,2)/6
 w=K.diff(z,4)/120
 return F,Z,v,w
def array(fs):
 p=[S.Poly(g,x,y,z) for g in fs]
 d=lcm(*(int(S.denom(c)) for f in p for c in f.coeffs()))
 a=np.zeros((len(p),*((13,13,6) if len(fs)==7 else (11,11,6))),dtype=object)
 for i,f in enumerate(p):
  for k,c in f.terms():a[(i,)+k]=int(c*d)
 return a,d
@lru_cache(None)
def subst(n,L,R):
 d=lcm(L.denominator,R.denominator)
 a,b=int(L*d),int(R*d)
 g=np.zeros((n+1,n+1),dtype=object)
 for j in range(n+1):
  for i in range(j+1):
   q=comb(j,i)*b**i*a**(j-i)*d**(n-j)
   for t in range(n-j+1):g[t+i,j]+=q*comb(n-j,t)
 return g,d**n
def transform(ar,box):
 P,d=ar
 for k,(l,h) in enumerate(box):
  m,D=subst(P.shape[k+1]-1,l,h)
  P=np.moveaxis(np.tensordot(m,P,axes=(1,k+1)),0,k+1)
  d*=D
 return P,d
def bc(ar,box):
 P,d=transform(ar,box)
 m=len(P[0])-1
 D=lcm(*(comb(n,i) for n in [m,5] for i in range(n+1)))
 return P*np.array([D**3//(comb(m,i)*comb(m,j)*comb(5,k)) for i in range(m+1) for j in range(m+1) for k in range(6)],dtype=object).reshape(m+1,m+1,6),d*D**3
def polys(i,j,k):
 F,Z,v,w=functions(i,j,k)
 if (i,j,k)==(0,0,3):
  return [F,rho*F+H*v,rho*F+H*(v+Z*w),F+H+Z*(rho-v),F+H+Z*(rho-v-Z*w),F-Z*v,F-Z*(v+Z*w)]
 b=cuts[k][2]; hs=([0,H] if not b else [0,b*H.subs(z,-z),b*H.subs(z,-z)+H] if k==1 else [0,H,H+b*H.subs(z,-z)])
 weights=[0,1] if not b else [0,b if k==1 else 1,1+b]
 return [F+h+extra for h,L in zip(hs,weights) for extra in (0,Z*(rho*L-v),Z*(rho*L-v-Z*w))]
