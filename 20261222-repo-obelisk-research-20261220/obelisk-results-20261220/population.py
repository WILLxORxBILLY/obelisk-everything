"""Build a bit-parallel comparison over all fixed-size subsets, in batches sharing the first three parents."""
from parent_check import *
from itertools import combinations
Eidx=[tuple(N.index(x) for x in t) for t in E]
def closure_count(k):
 total=win=0
 for a,b,c in combinations(range(31-k),3):
  from math import comb
  n=comb(27-c,k-3)
  a1=bytearray((n+7)//8)
  cols=[a1.copy() for j in N]
  for i,t in enumerate(combinations(range(c+1,28),k-3)):
   v=i>>3;bit=1<<(i%8)
   for x in t:cols[x][v]|=bit
  assert i+1==n
  s=[int.from_bytes(x,'little') for x in cols]
  s[a]=s[b]=s[c]=(1<<n)-1
  while True:
   prev=s.copy()
   for i,j,u,v in Eidx:
    x,y,z,t=s[i],s[j],s[u],s[v];xy=x&y;zt=z&t
    s[i]=x|(y&zt);s[j]=y|(x&zt);s[u]=z|(t&xy);s[v]=t|(z&xy)
   if s==prev:break
  total+=n
  win+=bin(reduce(lambda a,b:a&b,s)).count('1')
 assert total==comb(28,k)
 print(k,'initial parents,',total,'sets,',win,'reach all 28',flush=True)
 return win
assert closure_count(8)==0
assert closure_count(9)==2822904
