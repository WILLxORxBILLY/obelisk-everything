"""Generate exact certificates for the word/demicube switch and its left neighbor."""
import sys
import sympy as sp
from fractions import Fraction as R
assert sys.argv[1:] in ([], ['--neighbor'])
neighbor = bool(sys.argv[1:])
q = R(5,36) if neighbor else R(7,50)
e = 1+12*q
reserve = R(1,10000) if neighbor else R(1,1000)
def contact(j):
 return j < 6 and (j >= 3 or not neighbor)
x,y=sp.symbols('x y')
def poly(z,D):
 t=z-1
 F,G,H=([100000*(1+e/5),76900 if neighbor else 77189,-3393],[100000*(1-e/5),-142715,-111723],[102418,90463,14711]) if D else ([100000,-6664,-20158],[57500,-153783,-112509],[-132215,-88895,34357])
 return tuple((int(k<2)+sum(t**(i+1)*R(v,100000) for i,v in enumerate(T))) for k,T in enumerate([F,G,H]))
def polys(j):
 S=((4,R(16,5),2,0),(-4,R(16,5),-2,0),(0,-R(4,5),0,4),(R(25,8),R(25,4),R(5,2),0),(R(5,8),-R(5,4),R(1,2),6),(-R(15,8),R(5,4),-R(3,2),4),(1,0,1,4),(-1,0,-1,4))
 c,e,o,h=S[j]
 a=2 if j<3 or j>5 else R(5,2)
 b=2 if j<3 else R(5,2)
 H=b*x*x+a*y*y+2*o*x*y-h
 L=(R(5,8)+5*q/4)*x*x*y*y+q*(a*y*y+b*x*x-a*b)
 f,g,t=poly(x,a!=2)
 r,s,u=poly(y,b!=2)
 dot=(f*r+t*u)
 if j>=6:dot=R(82,100)*dot+R(135,100)*(f*u-t*r)
 K=L+c*dot+e*g*s
 return K.expand(),H
def bern(p, X, Y):
 """Bicubic Bernstein table on [0,X] x [0,Y]."""
 from math import comb
 q=sp.Poly(p,x,y)
 assert max(q.degree_list())<=3
 a={(i,j):R(c)*X**i*Y**j/(comb(3,i)*comb(3,j)) for (i,j),c in q.terms()}
 return tuple(tuple(sum(c*comb(k,i)*comb(l,j) for (i,j),c in a.items()
                       if i<=k and j<=l) for k in range(4)) for l in range(4))
def halves(B):
 """Transposed integer tables, both denominators multiplied by 8."""
 L,Rt=[],[]
 for p,q,r,s in zip(*B):
  m=p+3*q+3*r+s
  L.append((8*p,4*(p+q),2*(p+2*q+r),m))
  Rt.append((m,2*(q+2*r+s),4*(r+s),8*s))
 return (L,Rt)
def split(B):
 return [U for V in halves(B) for U in halves(V)]
def run(j,ledger):
 from math import lcm
 from collections import Counter
 X=R(141422 if j<3 or j>=6 else 158114,100000)
 Y=R(141422 if j<3 else 158114,100000)
 assert X*X>=(2 if j<3 or j>=6 else R(5,2))
 assert Y*Y>=(2 if j<3 else R(5,2))
 K,H=polys(j)
 K+=(reserve*((x-1)**2+(y-1)**2) if contact(j) else reserve)
 C=(H-K,-K)
 r=R(1,4096)
 if contact(j):
  if j in (2,4):
   slope=(R(17,40) if j==2 else e/6)+(x+y-2)
   m=(slope*H-K)
   C+= (m,slope,1-slope)
   assert 0<slope.subs({x:1-r,y:1-r})<slope.subs({x:1+r,y:1+r})<1
  else:m=C[1 if j==5 else 0]
  P=sp.Poly(m.subs({x:x+1,y:y+1}),x,y)
  assert all(P.coeff_monomial(b)==0 for b in (1,x,y))
  bound=min(P.coeff_monomial(x*x),P.coeff_monomial(y*y))-abs(P.coeff_monomial(x*y))/2
  bound-=sum(abs(c)*r**(l+k-2) for (l,k),c in P.terms() if l+k>2)
  assert bound>0
  print('local',j,'quadratic reserve',bound)
 tables=[bern(p,X,Y) for p in C]
 den=lcm(*(c.denominator for b in tables for row in b for c in row))
 tables=[tuple(tuple(int(v*den) for v in row) for row in b) for b in tables]
 counts=Counter()
 def rec(T,path='',i=0,k=0):
  u=[min(min(row) for row in b) for b in T]
  d=len(path)
  if u[0]>=0:method='H'
  elif u[1]>=0:method='zero'
  elif len(T)==5 and min(u[2:])>=0:method='slope'
  elif contact(j) and (1-r)*2**d<=i*X and (i+1)*X<=(1+r)*2**d and (1-r)*2**d<=k*Y and (k+1)*Y<=(1+r)*2**d:method='local'
  else:
   if d>=24:raise ValueError(('unproved',j,path,i,k))
   return sum(rec(t,path+str(z),2*i+z%2,2*k+z//2) for z,t in enumerate(zip(*(split(w) for w in T))))
  counts[method]+=1
  ledger.write(f'{j},{path},{method}\n')
  return R(1,4**d)
 area=rec(tables)
 assert area==1
 print('relation',j,'covered',sum(counts.values()),dict(counts))
if __name__=='__main__':
 if not __debug__: raise RuntimeError('Run without -O')
 assert 82**2+135**2 < 25000
 with open('neighbor.csv' if neighbor else 'ledger.csv','w') as f:
  f.write('relation,path,method\n')
  for j in range(8):run(j,f)
