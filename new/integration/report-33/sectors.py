"""Suffix budgets. Exact unbounded knapsack for necessary multiplicities, two ways."""
from math import comb,isqrt
from bridge import write
def cost(m):
 k=max(8,m)
 while (k==8 and m>2)or any(comb(k,j)*2**(k-j)%256 for j in range(m)):k+=1
 return k
def run(n,d):
 h=n//min(n,d)
 dp=[0]+[-1]*n;back=[None]*(n+1)
 # For a fixed m, track best predecessor in each admissible residue.
 rows=[]
 for m in range(1,isqrt(n)+1):
  k=((cost(m)+h-1)//h)*h
  a=m*k
  if a>n:continue
  for z in range(min(h*m,n-a+1)):
   top=-1
   for t in range(z+a,n+1,h*m):
    if dp[t-a]>top:top=dp[t-a];p=t-a
    if top>=0 and top+m*m>dp[t]:
     dp[t]=top+m*m;back[t]=p,m,(t-p)//m
 # Independent audit by vectorized item relaxations, including nonminimal multiplicities.
 import numpy as np
 test=np.full(n+1,-1,dtype=np.int32);test[0]=0
 for m in range(1,isqrt(n)+1):
  for k in range(cost(m),n//m+1):
   if (k*d)%n:continue
   a=m*k;b=m*m
   while a<=n:
    test[a:]=np.maximum(test[a:],np.where(test[:-a]>=0,test[:-a]+b,-1))
    a*=2;b*=2
 assert np.array_equal(test,dp)
 t=n
 while t:
  t,m,k=back[t];rows.append([m,k])
 assert sum(m*k for m,k in rows)==n and sum(m*m for m,k in rows)==dp[n]
 print('Prefix',n,'divisor',h,'max',dp[n],rows)
 return dict(n=n,divisor=h,cap=dp[n],blocks=rows)
ans=[run(n,d) for n,d in [(16,256),(256,256),(4096,256),(4096,1024),(4096,4096)]]
assert [a['cap']for a in ans]==[4,173,3908,3916,3916]
write('sectors',dict(costs=list(map(cost,range(1,65))),caps=ans))
