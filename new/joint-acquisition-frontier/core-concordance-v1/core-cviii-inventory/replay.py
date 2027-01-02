from collections import Counter
from math import comb, factorial
from itertools import combinations
def bases(n):
 vs=[x for x in range(1,1<<n) if x.bit_count()%2]
 adj=[sum(1<<j for j in range(i+1,len(vs)) if not ((v&vs[j]).bit_count()%2)) for i,v in enumerate(vs)]
 def go(mask,cur):
  if len(cur)==n:yield tuple(cur);return
  while mask.bit_count()>=n-len(cur):
   bit=mask&-mask; i=bit.bit_length()-1;mask^=bit
   yield from go(mask&adj[i],cur+[vs[i]])
 yield from go((1<<len(vs))-1,[])
def C(n,k):return comb(n,k) if n>=k else 0
def expected(n,k):return factorial(n)//(factorial(n-4*k)*24**k*factorial(k))
print("n,all_unordered,extra0,extra8,extra16,weight<=3")
for n in range(1,10):
 hist=Counter(); low=Counter()
 for a in bases(n):
  w=[i.bit_count() for i in a]
  cost=sum(w)-n;hist[cost]+=1
  if max(w)<=3:low[cost]+=1
 assert {k:v for k,v in hist.items() if k<=16}=={k:v for k,v in {0:1,8:C(n,4),16:15*C(n,6)+35*C(n,8)}.items() if v}
 assert low=={8*k:expected(n,k) for k in range(n//4+1)}
 if n%2==0:assert all(hist[c]==hist[n*(n-2)-c] for c in hist)
 print(n,sum(hist.values()),hist[0],hist[8],hist[16],sum(low.values()),"spectrum",sorted(hist.items()))
