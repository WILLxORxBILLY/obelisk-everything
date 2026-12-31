"""Independent polynomial construction, direct power conversion and binomial restriction."""
from fractions import Fraction as R
from math import comb,lcm
import csv, json, sympy as S,numpy as np
from multiprocessing import Pool
from functools import lru_cache
if not __debug__: raise ValueError('enable assertions')
a,b,m=S.symbols('a b m')
Z=S.symbols('Z')
p,q=a*a,b*b
u=R(3,5)
regions=[(R(0),R('.63')),(R('.63'),R(1))]
intervals=[(-1,-1),(-1,-u),(-u,0),(0,R('.2')),(R('.2'),R('.9')),(R('.9'),1)]
intervals+=intervals[1:2]+intervals[4:5]
qmat=[S.Matrix([[S.Rational(v)for v in row]for row in mat])for mat in json.load(open("kernel.json"))]
for M in qmat:
 assert M==M.T and all(c>0 for c in (-M).charpoly().all_coeffs())
def phi(s,k,j):
 x=2*s-R(9,10)
 n={4:4,5:5}.get(k,6)
 c={4:8*(s-R(2,5))*(s-R(1,2)),5:3*(s-R(2,5))}.get(k,1)
 t=R(3969,4000)-R(5,2)*s if j==0 else 0
 return S.Matrix([c*x**v for v in range(n)]+[t*t,t**3,t**4])*(R(4999997,5000000) if j==0 else 1)
@lru_cache(None)
def radial(i,j):
 return [(k,(phi(p,k,i).T*h*phi(q,k,j))[0].expand())for k,h in zip([1,2,3,5,4],qmat,strict=True)]
@lru_cache(None)
def leg(k):
 # Uniform average via antiderivative, substituting the wedge square.
 X,Y=S.symbols('X Y')
 T=S.gegenbauer(k,R(3,2),X)
 v=S.integrate(T,X)/T.subs(X,1)
 f=S.Poly(((v.subs(X,m+Y)-v.subs(X,m-Y))/(2*Y)).expand(),Y)
 assert all(h%2==0 for (h,),_ in f.terms())
 return sum(c*Z**(h//2) for (h,),c in f.terms())
def transform(A,axis,M):
 return np.moveaxis(np.tensordot(M,A,axes=(1,axis)),0,axis)
@lru_cache(None)
def power(n,x,y):
 # Monomials in x+(y-x)t, then t^j in degree n Bernstein form
 P=[[sum(R(comb(i,h)*comb(k,h),comb(n,h))*x**(i-h)*(y-x)**h for h in range(min(i,k)+1)) for i in range(n+1)]for k in range(n+1)]
 d=lcm(*(v.denominator for row in P for v in row))
 return np.array([[int(v*d) for v in row] for row in P],dtype=object),d
def bern(fs,box,n=10):
 polys=[S.Poly(f,a,b,m)for f in fs]
 d=lcm(*(int(S.denom(x)) for h in polys for x in h.coeffs()))
 A=np.zeros((len(fs),n+1,n+1,6),dtype=object)
 for k,h in enumerate(polys):
  for i,v in h.terms():A[(k,)+i]=int(v*d)
 for i,(l,r) in enumerate(box,1):
  P,c=power(A.shape[i]-1,l,r);d*=c;A=transform(A,i,P)
 return A,d
@lru_cache(None)
def bisect(n,side):
 A=np.array([[comb(i,j)*2**(n-i) for j in range(n+1)]for i in range(n+1)],dtype=object)
 return A[::-1,::-1] if side else A
H=(m+a*b)**2-(1-p)*(1-q)
N=H.subs(m,-m)
rho=R(24,25)
def local(tag,k,F,T,V):
 t={'D':R('.4'),'W':R('.5')}[tag]
 z={'D':{2:-u,3:R('.2'),5:1},'W':{0:-1,1:-1,2:0,3:0,5:1}}[tag][k]
 e=R(1,40000 if tag=='D' else 5000)
 base=R('0.63245553203')if tag=='D'else R('0.707106781')
 assert (base-e)**2<t<(base+e)**2
 box=((base-e,base+e),)*2+((z-e,z+e),)
 h=R(3,5) if k==1 else 0
 l={0:R('.425')+R('.41')*(p+q-1)+R('.618')*m,R('.2'):R(67,150)+3*(p+q-R('.8')),-u:0}.get(z,R('.38') if k==1 else 1)
 g=S.expand(F+l*H+h*N);dirs=[a,b] if z else [a,b,m]
 at={a:S.sqrt(t),b:S.sqrt(t),m:z}
 assert all(S.simplify(f.subs(at))==0 for f in [g]+[g.diff(i) for i in dirs])
 B,d=bern([l,1-l,rho*(l+h)-V[0],rho*(l+h)-V[1],g.diff(m)]+[g.diff(i,j) for i in dirs for j in dirs],box)
 assert min(B[:2].flat)>=0
 U=max(map(abs,B[2:4].flat))
 if abs(z)==1:
  if k!=0:assert min((-z*B[4]).flat)>2*e*U
 else:
  assert min(B[2:4].flat)>0
  if z:assert min(((-1 if z>0 else 1)*B[4]).flat)>0
 for i in range(len(dirs)):
  assert min(B[5+i*(len(dirs)+1)].flat)>sum(max(map(abs,B[5+i*len(dirs)+j].flat)) for j in range(len(dirs)) if i!=j)
 return box
def verify(arg):
 code,rows=arg
 i,j,k=map(int,code)
 l,r=intervals[k];top=(regions[i],regions[j],(R(l),R(r)))
 c=u if k in (1,4) else 0
 K=sum(t*leg(h)*(1+c*(-1)**h)for h,t in radial(i,j))
 Q=K.expand().collect(Z)
 W=(1-m if l>=0 else 1+m)**2
 V=[Q.coeff(Z,1)+w*Q.coeff(Z,2) for w in (0,W)]
 reserve=((p-q)**2+sum((x*x-R('.9')*x+R('.2'))**2 for x in [p,q]))/5000
 F=(1+c)*(R('.14')*(1-p)*(1-q)-R('.94')*p*q-reserve)-Q.subs(Z,0)+{6:R(1,20),7:R(3,40)}.get(k,0)
 if code=='003':
  fs=[F]+[rho*F+H*v for v in V]+[F+H+W*(rho-v)for v in V]+[F-W*v for v in V]
 else:
  pairs=[(0,0),(0,u),(1,u)]if k==1 else [(0,0),(1,0),(1,c)] if k==4 else [(0,0),(1,0)]
  fs=[F+h*H+t*N+e for h,t in pairs for e in [0]+[W*(rho*(h+t)-v)for v in V]]
 B,d=bern(fs,top,12 if code=='003' else 10)
 cases={}
 leaves={row[1]:row[2:]for row in rows}
 assert len(leaves)==len(rows) and sum(R(1,2**len(k))for k in leaves)==1
 def walk(path,bounds,B,d):
  if path in leaves:
   label,weight,s=leaves.pop(path)
   if label in ['W','D']:
    if label not in cases:cases[label]=local(label,k,F,W,V)
    assert all(l<=x<=y<=h for (x,y),(l,h)in zip(bounds,cases[label]))
    return
   if code=='003':
    assert label=='knot'
    v=max(min(B[:5].flat),min(min(B[0].flat),min(B[-2:].flat)))
   else:
    p=3*int(label);t=R(weight)
    assert 0<=p<=len(B)-6 and 0<=t<=1
    l,h=t.numerator,t.denominator
    v=min((B[p:p+3]*(h-l)+B[p+3:p+6]*l).flat);d*=h
   assert R(v,d)==R(s)>0
   return
  assert len(path)<85
  j=max(range(3),key=lambda n:(bounds[n][1]-bounds[n][0])/(2 if n==2 else 1))
  lo,hi=bounds[j];mid=(lo+hi)/2;n=B.shape[j+1]-1
  for bit,interval in enumerate([(lo,mid),(mid,hi)]):
   walk(path+str(bit),bounds[:j]+(interval,)+bounds[j+1:],transform(B,j+1,bisect(n,bit)),d*2**n)
 walk('',top,B,d)
 assert not leaves
 return code,len(rows),''.join(sorted(cases))
if __name__=='__main__':
 rows=list(csv.reader(open('cells.csv')))[1:]
 groups=[(key,[r for r in rows if r[0]==key])for key in [t+str(k) for t in ['00','01','11'] for k in range(8)]]
 assert sum(len(r) for _,r in groups)==len(rows)
 with Pool(4)as pool:
  for entry in pool.imap(verify,groups):print(*entry[:2],entry[2] or '-',flush=True)
 print(len(rows),'leaves, 24 roots, full coverage and exact slack verified.')
