from itertools import permutations,product
from fractions import Fraction as F
import math,numpy as np
rng=np.random.default_rng(1234)
def report_group(g,op):
 q=len(g);n=3;U=F(1,q);r=F(3,4);t=r**n
 words=list(product(g,repeat=3))
 def mul(x):return op(op(*x[:2]),x[2])
 centers=[w for w in words if mul(w)==g[0]]
 assert len(centers)==q**2
 def pc(w,s):return math.prod(r*(a==b)+(1-r)*U for a,b in zip(w,s))
 assert all(sum(pc(w,s) for s in centers)/len(centers)==(1-t+t*q*(mul(w)==g[0]))*U**3 for w in words)
 X=np.array([[[int(op(a,b)==c)for b in g]for c in g] for a in g],dtype=float)
 assert all(np.trace(X[i]@X[j]@X[k])==q*(mul((g[i],g[j],g[k]))==g[0])for i,j,k in product(range(q),repeat=3))
 def f(u):return ((1+(q-1)*u)*math.log1p((q-1)*u)+(q-1)*(1-u)*math.log1p(-u))/q
 for n in [3,4,6]:
  m=q-1
  lo=.5;hi=1.
  for _ in range(48):
   a=(lo+hi)/2
   if a*m/q*math.log((1+m*a)/(1-a))>n*f(a):hi=a
   else:lo=a
  p=rng.dirichlet([.3]*q,4000);s=np.linalg.svd(np.einsum('ij,jab->iab',p,X),compute_uv=False)[:,1:]
  mp=(s**n).mean(axis=1)
  d=(p*np.log(q*p)).sum(axis=1)
  phi=np.array([f(a)*u/a**n if u<a**n else f(u**(1/n))for u in mp])
  assert min(d-phi)>-1e-10
 print('order',q,'centers',len(centers),'output probabilities checked',len(words),'moment tests',12000)
report_group(list(range(6)),lambda a,b:(a+b)%6)
report_group(list(permutations(range(3))),lambda a,b:tuple(a[i] for i in b))
# rational lower bounds, all constants positive
def logs(x):
 j=0
 while x>2:x/=2;j+=1
 assert x>=1
 def bound(u):
  v=(u-1)/(u+1)
  L=sum(2*v**(2*i+1)/(2*i+1)for i in range(20));return L,L+2*v**41/(41*(1-v*v))
 return tuple(a+j*b for a,b in zip(bound(x),bound(F(2))))
def rootup(x,k):
 l=F(0);r=F(1)
 for i in range(50):
  a=(l+r)/2
  if a**k>=x:r=a
  else:l=a
 return r
for m,k,mode,value in [(i,2,'F',v) for i,v in zip(range(5,11),[143,272,342,408,471,530])]+[(3,3,'F',367),(4,3,'F',687),(3,2,'B',16),(4,2,'B',181)]:
 q=F(m+1);l,h=[a*q/m for a in logs(q)];e0,e1=[min(1/(2*q),1/(k*(k+1)*z))for z in (h,l)]
 # coarse round before log to reduce denominator growth
 u=F((m/e0*10**25).__ceil__(),10**25)
 V=logs(u)[1]
 if mode=='B':
  B=1+(1-e1)*k*(1-rootup(e1/(m*(1-e1)),k))*(1-(k-1)*e1/2)
  gap=l*B-V-1+e0/2
 else:gap=l-V-1+(k*l-F(1,2))*(1-rootup(e1/m,k))-F(1,k*(k+1))
 assert gap>F(value,1000)
 print('certified',m,k,mode,float(gap))
