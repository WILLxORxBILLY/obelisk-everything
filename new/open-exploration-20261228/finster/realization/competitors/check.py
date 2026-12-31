"""Rational outward certificate. Integer de Casteljau for compact coverage."""
import sympy as S, numpy as np
import json,math,itertools,sys,csv
from fractions import Fraction as Q
from math import comb,lcm
assert __debug__
x,y,z=S.symbols('x y z')
s=x*x;t=y*y
U=[S.Matrix([[S.Rational(u) for u in row] for row in m]) for m in json.load(open('zonal.json'))]
for u in U:assert u==u.T and all(u[:i,:i].det()>0 for i in range(1,6))
B=lambda a:S.Matrix([(2*a-S.Rational(9,10))**i for i in range(5)])
K=sum((B(s).T*u*B(t))[0]*P for u,P in zip(U,[z,(5*z*z-1)/4,(7*z**3-3*z)/4]))
H=s+t-1+z*z+2*x*y*z
R=Q('0.0001')*((s-t)**2+(s-Q('.4'))**2*(s-Q('.5'))**2+(t-Q('.4'))**2*(t-Q('.5'))**2)
F=S.expand(Q('.14')-Q('.14')*(s+t)-Q('.8')*s*t-K-R)
def poly(f):
 a=np.zeros((9,9,4),dtype=object)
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
V=S.expand((B(s).T*(S.Rational(5,12)*U[1]+S.Rational(7,4)*z*U[2])*B(t))[0]+S.Rational(1,1000))
centers={}
def local(name,r,c,sgn,w):
 g=S.expand(F+w*H)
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
  if w not in (0,1):
   W=bc(w,b)
   if min(W.flat)<0 or max(W.flat)>1:continue
  if abs(sgn)==1 and min(bc(sgn*g.diff(z),b).flat)<=0:continue
  M=[[bc(g.diff(i,j),b) for i in (x,y,z)[:dim]] for j in (x,y,z)[:dim]]
  if any(min(M[i][i].flat)<=sum(max(map(abs,M[i][j].flat)) for j in range(dim) if j!=i) for i in range(dim)):continue
  if name!="W-" and min(bc(w-V,b).flat)<=0:continue
  centers[name]=b;print(name,den);return
 raise AssertionError(name)
local("W+",Q('.5'),Q(1),-1,1)
local("W-",Q('.5'),Q(-1),2,1)
local("W0",Q('.5'),Q(0),0,Q('.425')+Q('.48')*(s+t-1)+Q('.675')*z)
local("D+",Q('.4'),Q(1),-1,1)
local("D-",Q('.4'),Q('-.6'),1,0)
local("D0",Q('.4'),Q('.2'),-1,Q(67,150)+Q('.8')*(s+t-Q('.8')))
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
def visit(j,path,box,P,scale):
 t=price(P)
 if t:
  a,b=t
  slack=min((P[::2]*(b-a)+P[1::2]*a).flat)
  assert slack>0
  m=Q(slack,b*scale)
  ledger.append((j,path,str(Q(a,b)),str(m)))
  return
 for k,v in centers.items():
  if all(a>=l and b<=h for (a,b),(l,h) in zip(box,v)):
   ledger.append((j,path,k,'0'));return
 assert len(path)<75,(j,path,box)
 k=max(range(3),key=lambda q:(box[q][1]-box[q][0])*(2 if q!=2 else 1))
 a,b=box[k];m=(a+b)/2
 for i,r in enumerate(split(P,k+1)):
  visit(j,path+str(i),box[:k]+(((m,b) if i else (a,m)),)+box[k+1:],r,scale*(1<<(r.shape[k+1]-1)))
for j,(a,b) in enumerate([(-1,-1),('-.6','.2'),('.9',1)]):
 box=((Q(0),Q(1)),)*2+((Q(a),Q(b)),)
 v=bc(F,box); w=bc(H,box)
 u=bc(V,box)
 A,d=scale(np.array([v,v+w,-u,1-u]))
 visit(j,'',box,A,d)
 print(j,len(ledger),max(len(t[1]) for t in ledger))
with open('cells.csv','w') as f:
 writer=csv.writer(f,lineterminator='\n')
 writer.writerow(['sector','path','payment','slack'])
 writer.writerows(ledger)
