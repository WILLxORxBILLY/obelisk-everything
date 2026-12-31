"""Rational outward certificate. Integer de Casteljau for compact coverage."""
import sympy as S, numpy as np
import json,math,itertools,sys,csv
from fractions import Fraction as Q
from math import comb,lcm
assert __debug__
x,y,z=S.symbols('x y z')
s=x*x;t=y*y
U=[S.Matrix(m)/10**7 for m in json.load(open('harmonics.json'))]
for u in U:assert u==u.T and all(u[:i,:i].det()>0 for i in range(1,u.rows+1))
def kernel(u):
 b=lambda a:S.Matrix([(2*a-1)**i for i in range(5-u.rows,5)])
 return (b(s).T*u*b(t))[0]
K=kernel(U[0])+kernel(U[1])*(z*z-Q('.2'))+kernel(U[2])*(21*z**4-14*z**2+1)/8
H=s+t-1+z*z+2*x*y*z
R=Q('.001')*((s-Q('.5'))**2+(t-Q('.5'))**2)
F=S.expand(Q('.14')-Q('.14')*(s+t)-Q('.8')*s*t-K-R)
base=F
def poly(f):
 a=np.zeros((9,9,5),dtype=object)
 for k,v in S.Poly(f,x,y,z).terms():a[k]=Q(int(v.p),int(v.q))
 return a
def scale(X):
 d=lcm(*(t.denominator for t in X.flat))
 return np.array([int(t*d) for t in X.flat],dtype=object).reshape(X.shape),d
def bc(f,box):
 # rational Bernstein coefficients of f subdivided at given rational endpoints
 A=poly(f)
 for k,(l,h) in enumerate(box):
  n=A.shape[k]-1
  def m(i,j):
   return sum(Q(comb(i,r)*comb(n-i,j-r),comb(n,j))*l**(j-r)*h**r for r in range(j+1) if r<=i and j-r<=n-i)
  M=np.array([[m(i,j) for j in range(n+1)] for i in range(n+1)],dtype=object)
  A=np.moveaxis(np.tensordot(M,A,axes=([1],[k])),0,k)
 return A
centers={}
def local(name,r,c,sgn,w):
 g=S.expand(F+w*H + Q(".075")*int(j==0)*(H-4*x*y*z) if c==0 else T-w*(H-4*x*y*z))
 u=S.sqrt(S.Rational(r))
 p={x:u,y:u,z:S.Rational(c)}
 assert all(S.simplify(a.subs(p))==0 for a in [g,g.diff(x),g.diff(y)])
 dim=3 if sgn==0 else 2
 if dim==3:assert S.simplify(g.diff(z).subs(p))==0
 for den in [500,1000,2000,5000,10000,20000,50000]:
  e=Q(1,den)
  lo=Q(math.isqrt((r*10**18).__floor__()),10**9)
  b=((lo-e,lo+e),)*2+((c-e*int(sgn<=0),c+e*int(sgn>=0)),)
  if sgn==2:b=b[:2]+((c,c),)
  if True:
   W=bc(w,b)
   if min(W.flat)<0 or max(W.flat)>(payment if c==0 else 1-payment):continue
  if abs(sgn)==1 and min(bc(sgn*g.diff(z),b).flat)<=0:continue
  M=[[bc(g.diff(i,j),b) for i in (x,y,z)[:dim]] for j in (x,y,z)[:dim]]
  if any(min(M[i][i].flat)<=sum(max(map(abs,M[i][j].flat)) for j in range(dim) if j!=i) for i in range(dim)):continue

  centers[name]=b;print(name,den);return
 raise AssertionError(name)
def split(A,k):
 P=A.swapaxes(k,0);L=np.empty_like(P);R=np.empty_like(P)
 n=len(P)-1
 for i in range(n+1):
  L[i]=P[0]*(1<<(n-i)); R[n-i]=P[-1]*(1<<(n-i))
  P=P[:-1]+P[1:]
 return L.swapaxes(k,0),R.swapaxes(k,0)
def price(P):
 l,p=0,1; h,q=1,1
 for v,w in zip(P[::2].flat,P[1::2].flat):
  if v>0 and w>0:continue
  if v<=0 and w<=0:return
  if v<=0 and l*(w-v)<=-v*p:l,p=-v,w-v
  if w<=0 and h*(v-w)>=v*q:h,q=v,v-w
 if l*q>=h*p:return
 # mediant improves strict positivity at the ends
 return (l+h,p+q)
ledger=[]
def visit(n,path,box,P,scale):
 for j in range(2):
  t=price(P[j:j+2])
  if not t:continue
  a,b=t
  slack=min((P[j]*(b-a)+P[j+1]*a).flat)
  assert slack>0
  m=Q(slack,b*scale)
  ledger.append((n,j,path,str(Q(a,b)),str(m)))
  return
 for k,v in centers.items():
  if all(a>=l and b<=h for (a,b),(l,h) in zip(box,v)):
   ledger.append((n,j,path,k,'0'));return
 assert len(path)<75,(j,path,box)
 k=max(range(3),key=lambda q:(box[q][1]-box[q][0])*(2 if q!=2 else 1))
 a,b=box[k];m=(a+b)/2
 for i,r in enumerate(split(P,k+1)):
  visit(n,path+str(i),box[:k]+(((m,b) if i else (a,m)),)+box[k+1:],r,scale*(1<<(r.shape[k+1]-1)))
box=((Q(0),Q(1)),)*3
for j in range(2):
 a=Q(2*j-1,4);payment=b=(1+a)/2
 F=base-a*x*y*z*(2-Q('1.8')*(1-z*z))
 G=F+b*H
 T=G+(1-b)*(H-4*x*y*z)
 local("W+",Q('.5'),Q(1),-1,Q('0.46') if j==0 else Q('.01'))
 local("W0",Q('.5'),Q(0),1,Q('.425')-Q('.075')*int(j==0)+Q(2)*(s+t-1))
 A,d=scale(np.array([bc(w,box) for w in (F,G,T)]))
 visit(j,'',box,A,d)
 print(len(ledger),max(len(t[2]) for t in ledger))
with open('cells.csv','w') as f:
 writer=csv.writer(f,lineterminator='\n')
 writer.writerow(['root','start','path','payment','slack'])
 writer.writerows(ledger)
