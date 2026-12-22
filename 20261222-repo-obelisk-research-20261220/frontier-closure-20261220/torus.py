from itertools import product
from collections import Counter
from functools import reduce
from operator import xor
def rank(vs):
 p={}
 for v in vs:
  while v:
   i=v.bit_length()
   if i not in p:p[i]=v;break
   v^=p[i]
 return len(p)
def support(v):
 while v:
  b=v&-v;yield b.bit_length()-1;v^=b
def check(s):
 V=list(product(range(s),repeat=2));m=len(V)
 def hop(p,t):
  x,y=p
  a,b=[(1,0),(0,1),(y,0),(0,x)][t]
  return ((x+a)%s,(y+b)%s)
 edges=[(p,t) for p in V for t in range(4) if hop(p,t)!=p]
 e={a:1<<i for i,a in enumerate(edges)}
 inc={v:0 for v in V};N=len(e)
 for (p,t),b in e.items():
  inc[p]^=b;inc[hop(p,t)]^=b
 def walk(p,d):
  z=0
  for t in d:z^=e.get((p,t),0);p=hop(p,t)
  return z
 C=[]
 for p in V:
  C.append(walk(p,[0,1])^walk(p,[1,0]))
  for t in (2,3):
   for i in range(2):
    path=[[ [0],[0,1] ],[ [0,1],[1] ]][t-2][i]
    C.append(walk(p,[i,t])^walk(p,[t]+path))
 assert all(reduce(xor,(inc[p] & z for p in V),0)==0 for z in C)
 for z in C:
  end=set()
  for j in support(z):
   v,t=edges[j];end.symmetric_difference_update([v,hop(v,t)])
  assert not end
 assert rank(C)==N-m+1
 assert max(bin(x).count('1') for x in C)<=5 and max(Counter(j for x in C for j in support(x)).values())<=7
 print('cycle rank',s,rank(C))
 if s>8:return
 tour=[(x,y) for y in range(s) for x in (range(s) if y%2==0 else reversed(range(s)))]
 def edge(i):
  v,u=tour[i%m],tour[(i+1)%m]
  return next(e[x,t] for x,y in [(u,v),(v,u)] for t in [0,1] if hop(x,t)==y)
 M=((0,1,2),(1,3,4))
 def b(i,j):return 1<<(i*m+j%m)
 X=[];Z=[]
 for i in range(m):
  for t in range(2):
   X.append(sum(b(j,i+M[t][j]) for j in range(3))^b(3+t,i)^b(3+t,i+1)^((edge(i)<<(5*m+N)) if t==0 else 0))
  for j in range(3):
   Z.append(sum(b(3+t,i-M[t][j]) for t in range(2))^b(j,i)^b(j,i-1)^((edge(i-1)<<(5*m)) if j==0 else 0))
  X.append(b(0,i)^(inc[tour[i]]<<(5*m)))
  Z.append(b(3,i)^(inc[tour[i]]<<(5*m+N)))
 X.extend(z<<(5*m+N) for z in C)
 Z.extend(z<<(5*m) for z in C)
 assert not any(bin(x&z).count('1')%2 for x in X for z in Z)
 v=sum(b(1,i) for i in range(m))
 assert rank(X+[v])==rank(X)+1 and all(bin(v&z).count('1')%2==0 for z in Z)
 assert 5*m+2*N-rank(X)-rank(Z)==1
 print('mixed',s,5*m+2*N,rank(X),rank(Z),max(bin(x).count('1') for x in X+Z),max(Counter(j for x in X+Z for j in support(x)).values()))
for s in (4,6,8,10,12,16,20,24,32):check(s)
