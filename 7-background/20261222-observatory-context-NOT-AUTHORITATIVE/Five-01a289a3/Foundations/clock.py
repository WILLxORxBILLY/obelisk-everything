from reduce import run
from itertools import permutations
import json
def verify(u):
 n=u*u+1;A=set(range(u));B=set(range(u,n,u))
 d={b-a:a for a in A for b in B}
 assert len(d)==u*u and min(d)==1 and max(d)==n-1
 h=[0 if i in A else 2 if i in B else 1 for i in range(n)]
 f=[(i+1)%n for i in range(n)]
 for i,j in permutations(range(n),2):
  t=(d[(j-i)%n]-i)%n
  assert h[(i+t)%n]==0 and h[(j+t)%n]==2
 return 'finite',dict(records=h,targets=list(range(n)),actions=[f])
V=run('shifts',[verify(i) for i in range(2,13)])
for u,v in enumerate(V,2):
 assert v['memory']['states']==u*u+1
 print(u,u*u+1,'ordered pairs checked',u*u*(u*u+1))
