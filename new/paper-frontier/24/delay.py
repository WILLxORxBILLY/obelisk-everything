from fractions import Fraction as F
from pathlib import Path
import numpy as np
for h in range(2,257):
 w=F(h,2*(h-1))
 assert w/h==w/(h*(h-1))+(1-w)/(h-1)==F(1,2*(h-1))
 for k in range(1,h):
  l=h-k
  a=F(l*l,k*k+l*l)
  assert (1-a)*l/(k*(h-1))==a*k/(l*(h-1))==F(k*l,(h-1)*(k*k+l*l)), (h,k,l,a,(1-a)*l/(k*(h-1)),a*k/(l*(h-1)))
 for m in range(h+1):
  p=F(h-1,h) if m==1 else int(m>0)
  assert (h-1)*(1-p)+(m-p)>=1
P=np.eye(h)-1/h
Z=np.zeros_like(P)
for i in range(h):
 for j in range(i):
  Z[i,i]+=1;Z[j,j]+=1;Z[i,j]-=1;Z[j,i]-=1
assert np.array_equal(Z/h,P)
assert np.linalg.matrix_rank(P)==h-1
X=P*np.sqrt(h/(h-1))
for k in [1,2,15,64,127,128,193,255]:
 v=X[:,:k].sum(axis=1);v/=np.linalg.norm(v)
 E=F((h-k)**2,k*k+(h-k)**2)*1.
 R=E*np.outer(v,v);R[:k,:k]+=np.eye(k)-1/k
 p=(X*(R@X)).sum(axis=0)
 assert np.allclose(np.r_[1-p[:k],p[k:]],k*(h-k)/((h-1)*(k*k+(h-k)**2)),rtol=0,atol=1e-12)
print('Every k at sizes 2..256, 32640 pair effects, 8 direct matrix tests.')
print('Singleton errors quantum',F(1,1+(h-1)**2),'immediate',w/h,'ratio',w/h*(1+(h-1)**2))
s=next(l.split()[-1] for l in Path('lift155.txt').read_text().splitlines() if l.startswith('witness'))
g=[0]*11
for i in range(11):
 for j in range(i):
  t=i*(i-1)//2+j
  if (ord('J?AA@AOU@I?'[1+t//6])-63)>>(5-t%6)&1:g[i]|=1<<j;g[j]|=1<<i
word=[ord(a)-48 for a in s]
def col(j):
 x=0
 for i in word:x^=((i==j)^((x&g[i]).bit_count()%2))<<i
 return x
res=[col(i) for i in range(11)]
print('word',len(word),'action',res)
assert sum(1<<i for i,x in enumerate(res) if x!=(1181>>i&1)*1181)==834
print('graph',g)
