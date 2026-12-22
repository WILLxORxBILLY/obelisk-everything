from sympy import Matrix
from itertools import combinations
from collections import Counter
from pathlib import Path
import json
def families(n):
 hits=[m for m in range(1,2**n)if bin(m).count('1')%2==0]
 for k in range(1,len(hits)+1):
  for rows in combinations(hits,k):
   if all(any(m>>i&1 for m in rows)for i in range(n)):yield rows
def null(n,rows):
 A=[[(m>>i)&1 for i in range(n)]for m in rows]
 for i in range(n):
  if any(i!=j and all((m>>i&1)==(m>>j&1)for m in rows)for j in range(n)):
   A.append([int(i==j)for j in range(n)])
 L=Matrix(A).nullspace()
 assert len(L)<=1
 if not L:return [0]*n
 v=L[0];assert all(abs(x)==1 for x in v)
 return list(map(int,v))
data=[dict(n=n,hits=h,seed=null(n,h))for n in range(1,5)for h in families(n)]
print(len(data),Counter((v['n'],any(v['seed']))for v in data))
Path('one-square.json').write_text(json.dumps(data,indent=1))
