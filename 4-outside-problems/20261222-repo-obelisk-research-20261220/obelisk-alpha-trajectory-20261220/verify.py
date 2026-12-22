from fractions import Fraction as F
import math,numpy as np,itertools as it
f=lambda x:((1+x)*math.log1p(x)+(1-x)*math.log1p(-x))/2
l=math.log(2)
for t in [.000001,.0001,.001,.01,.1,.5]:
 s=t**(1/3)
 print('binary t, lower, upper bits',t,3*s*s/2/(1+3*s*s)/l,(3*f(s)-f(t))/l)
T=F(1,10**6);a,b=F(145,10000),F(156,10000)
assert a**3>3*T and b**3<F(3828,1000)*T and F(1414,1000)**2<2
lo=F(3,2)*b*b/(1+6*b+3*b*b)
hi=F(3,2)*a*a/(1-a*a)
assert lo>hi
print('C4 lower, V4 upper nats',lo,hi,float(lo),float(hi),'bits',float(lo)/l,float(hi)/l,'ratio',float(lo/hi),'limit',((1+2**1.5)/3)**(2/3))
rng=np.random.default_rng(72289)
for n in range(2,7):
 for grp in ['C4','V4']:
  A=np.array([1,-1,1,-1]);B=np.array([1,1,-1,-1]);C=A*B
  tr=[(1,[h]*n)for h in [A,B,C]] if grp=='V4' else [(1,[A]*n)]
  if grp=='C4':
   co=np.array([1,0,-1,0])*math.sqrt(2);si=np.array([0,1,0,-1])*math.sqrt(2)
   for s in it.product(range(2),repeat=n):
    if sum(s)%2:continue
    h=[[co,si][i] for i in s];h[0]=h[0]*(-1)**(sum(s)//2)
    tr.append((2**(1-n/2),h))
  cells=np.indices([4]*n)
  exp=(np.sum(cells,axis=0)%4 if grp=='C4' else np.bitwise_xor.reduce(cells,axis=0))==0
  G=4*exp-1;target=1+float(T)*G
  tn=sum(c for c,_ in tr);assert abs(tn-(3 if grp=='V4' else 1+2**(n/2)))<1e-9
  rec=sum(c*__import__('functools').reduce(np.multiply.outer,hs) for c,hs in tr)
  assert np.max(abs(rec-G))<1e-12
  if n>4:continue
  for fac in (1,1.5):
   rad=fac*(float(T)*tn)**(1/n);prob=fac**(-n)
   tot=np.zeros_like(target,dtype=float)+1-prob;V=0
   for c,hs in tr:
    for v in it.product([-1,1],repeat=n-1):
     u=v+(math.prod(v),)
     x=[rad*s*h for s,h in zip(u,hs)]
     law=__import__('functools').reduce(np.multiply.outer,[1+y for y in x])
     w=prob*c/tn/2**(n-1);tot+=law*w
     V+=w*sum((y**2).mean() for y in x)
   assert np.max(abs(tot-target))<1e-12 and np.min(tot)>0
   assert abs(V/n*rad**(n-2)-float(T)*tn)<1e-15
print('C4 V4 tensors n=2..6, laws and equality n=2..4 both radii PASS')
for n in range(2,12):
 x=rng.uniform(0,1,(2000,n));y=rng.uniform(0,1,(2000,n));u=((x/y).sum(axis=1)**2-((x/y)**2).sum(axis=1))*y.prod(axis=1)/n/(n-1)
 assert np.all(u<=np.mean(x*x,axis=1)*np.mean(y*y,axis=1)**((n-2)/2)+1e-11)
print('20,000 two-column permanent inequalities PASS')
