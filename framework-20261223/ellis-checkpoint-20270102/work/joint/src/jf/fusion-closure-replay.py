from itertools import combinations
from math import comb
from collections import deque
def canon_weight(n,k):return min(k,n-k)
def expected(n,k):
 if k==2:return {2}
 if n%4==2:return set(range(2,n//2+1,2))
 if k%4==2:return {w for w in range(2,n//2+1,2) if w%4==2}
 return set(range(2,n//2+1,2))
def weights_closure(n,k):
 s={2,k}
 while True:
  z=set(s)
  for a in s:
   for b in s:
    for c in range(max(0,a+b-n),min(a,b)+1):
     if c%2:z.add(canon_weight(n,a+b-2*c))
  if z==s:return s
  s=z
for n in range(6,82,2):
 for k in range(2,n//2+1,2):assert weights_closure(n,k)==expected(n,k),(n,k)
print('Exact orbit closure checked for all outside weight classes at every even n=6..80')
def brute(n,k):
 U=(1<<n)-1
 def canon(x):return min(x,U^x)
 pairs={canon((1<<i)|(1<<j)) for i,j in combinations(range(n),2)}
 start=pairs|{canon((1<<k)-1)}
 known=set(start);todo=deque(start);processed=[]
 while todo:
  a=todo.popleft()
  for b in processed:
   if (a&b).bit_count()%2:
    c=a^b
    if c not in known:known.add(c);todo.append(c)
  processed.append(a)
 return known
for n in [6,8,10,12,14]:
 for k in range(2,n//2+1,2):
  x=brute(n,k)
  actual={canon_weight(n,a.bit_count()) for a in x}
  assert actual==expected(n,k)
  target={a for a in range(1,1<<(n-1)) if a.bit_count()%2==0 and canon_weight(n,a.bit_count()) in expected(n,k)}
  assert x==target
  print('actual masks',n,k,len(x),'full',2**(n-2)-1)
print('All exact mask checks passed.')
