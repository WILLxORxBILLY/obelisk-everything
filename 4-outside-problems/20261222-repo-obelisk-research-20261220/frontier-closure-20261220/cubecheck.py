"""Test simultaneous fixing of overlapping logicals and a dependent control. No project imports."""
import itertools as I
def rank(W):
 b={}
 for v in W:
  while v:
   p=v.bit_length()
   if p in b:v ^= b[p]
   else:b[p]=v;break
 return len(b)
def binary(idx):return sum(1<<i for i in idx)
def trial(supports):
 X=[sum((1<<(off+i-1)) for i in range(1,8) if i&(1<<j)) for j in range(3) for off in [0,7,14]]
 Z=X[:]; n=21
 for S in supports:
  V=range(8);J=range(3)
  e={(u,u^(1<<j)):n+a for a,(u,j) in enumerate((u,j) for u in V for j in J if not u&(1<<j))}
  n+=len(e)
  def E(a,b):return 1<<e[min(a,b),max(a,b)]
  for u in V:X.append((1<<S[u] if u<len(S) else 0)^sum(E(u,u^(1<<j)) for j in J))
  for idx,z in enumerate(Z):
   U=[i for i,a in enumerate(S) if z>>a&1]
   assert len(U)%2==0
   for u,v in zip(U[::2],U[1::2]):
    for j in J:
     if (u^v)>>j&1: Z[idx]^=E(u,u^(1<<j));u^=1<<j
  for u in V:
   for j,k in I.combinations(J,2):
    a,b=1<<j,1<<k
    if not u&(a|b):Z.append(E(u,u^a)^E(u,u^b)^E(u^a,u^a^b)^E(u^b,u^a^b))
 assert not any(bin(x&z).count("1")%2 for x in X for z in Z)
 def distance(S,T):
  for d in range(1,4):
   for v in map(binary,I.combinations(range(n),d)):
    if not any(bin(v&t).count("1")%2 for t in T) and rank(S+[v])>rank(S):return d
  return ">3"
 k=n-rank(X)-rank(Z)
 res=(k,distance(X,Z),distance(Z,X))
 print(len(supports),n,rank(X),rank(Z),*res)
 assert res[:2]==(3-rank(list(map(binary,supports))),3) and res[2] in (3,">3")
a=[0,1,2,7,8,9];b=[7,8,9,14,15,16]
for S in [[],[a],[a,b],[a,b,a]]:trial(S)
