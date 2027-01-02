"""42 directions. Exact integer de Casteljau, following Report 10."""
import sys
from fractions import Fraction as R
import sympy as sp
from pathlib import Path
from math import lcm
assert __debug__
x,y=sp.symbols('x y')
reserve=R(1,1000)
def load():
    raw=list(map(int,Path('matrices.txt').read_text().split()))
    assert len(raw)==128
    return [sp.Matrix(4,4,raw[k:k+16])/100000 for k in range(0,128,16)]
U,W,a,b,p,r,z,X=load()
for m in (U,W,a,b,p,r,(4*U).row_join(X).col_join(X.T.row_join(a*R(5,8)))):
    assert m.is_symmetric()
    assert all(m[:j,:j].det()>0 for j in range(1,m.rows+1))
assert not any(z[0,:]) and z==z.T and not any(z)
def contact(j):return j in (0,1,2,5,7,9)
def polys(j):
 h,k=(2,2) if j<3 else (2,R(5,2)) if j<5 else (R(5,2),R(5,2))
 if j<5:
    J=[4*U+R(16,5)*W,-4*U+R(16,5)*W,-R(4,5)*W,X,-X][j]
    o=[2,-2,0,1,-1][j]
 else:
    s=15-2*j
    sig=(-1)**(j-5)
    J=R(5,8)*((a+sig*b)*s+(p+sig*r)*R(s*s-5,2))+sig*z
    o=R(s,2)
 H=k*x*x+h*y*y+2*o*x*y-h*k+o*o
 L=R(4,5)*x*x*y*y+R(7,50)*(h*y*y+k*x*x-h*k)
 K=L+sum(J[i,l]*(x-1)**i*(y-1)**l for i in range(4) for l in range(4))
 return K.expand(),H.expand()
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
 X=R(141422 if j<5 else 158114,100000)
 Y=R(141422 if j<3 else 158114,100000)
 assert X*X>=(2 if j<5 else R(5,2))
 assert Y*Y>=(2 if j<3 else R(5,2))
 K,H=polys(j)
 K+=(reserve*((x-1)**2+(y-1)**2) if contact(j) else reserve)
 C=(H-K,-K)
 r=R(1,4096)
 if contact(j):
  if j in (2,7):
   slope=(R(17,40) if j==2 else R(67,150))
   slope+=R((K.diff(x,y)-slope*H.diff(x,y)).subs({x:1,y:1}),2*H.diff(x).subs({x:1,y:1}))*(x+y-2)
   print("slope",j,slope)
   m=(slope*H-K)
   C+= (m,slope,1-slope)
   assert 0<slope.subs({x:1-r,y:1-r})<slope.subs({x:1+r,y:1+r})<1
  else:m=C[1 if j==9 else 0]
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
 with open('ledger.csv','w') as f:
  f.write('relation,path,method\n')
  for j in range(11):run(j,f)
