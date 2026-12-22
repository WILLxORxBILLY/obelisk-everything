from itertools import combinations,product
from math import comb
from native import run
def par(x):return bin(x).count('1')&1
def test(k):
 m=(1<<k)-1;E=[1<<i for i in range(k)];D=[x<<k for x in E];a=1<<(2*k);b=a*2
 Y=[a,b]+[a^x for x in D]
 def Q(z):return par((z&m)^((z>>k)&z&m))^int(z>=a)
 def B(x,y):return Q(x^y)^Q(x)^Q(y)
 def closure(V):
  U=set(V);P=list(V);i=0
  while i<len(P):
   x=P[i]
   for j in range(i):
    y=P[j]
    if x^y not in U and B(x,y):P.append(x^y);U.add(x^y)
   i+=1
  return U
 S=closure(E+Y)
 assert S=={z for z in range(4*a) if Q(z)}
 assert len(S)==2**(2*k+1)+2**k
 G=list(combinations(range(k),2))
 for mask in range(1<<len(G)):
  X=E.copy()
  for h,(i,j) in enumerate(G):
   if mask>>h&1:X[i]^=D[j];X[j]^=D[i]
  assert all(Q(x) for x in X)
  assert all(B(x,y)==B(u,v) for x,u in zip(X+Y,E+Y) for y,v in zip(X+Y,E+Y))
  assert all(B(X[i],E[j])==(mask>>h&1) for h,(i,j) in enumerate(G))
  if k<=3:assert closure(X+Y)==S
 n=len(G)
 cut=[sum(((c>>i^c>>j)&1)<<h for h,(i,j) in enumerate(G)) for c in range(1<<(k-1))]
 ranks=[];union={0}
 for t in range(1+(k-1).bit_length()):
  ranks.append(sum(any(x&u==x for u in union) for x in range(1<<n)))
  union={a|b for a in union for b in cut}
 assert ranks[-1]==1<<n
 print('k, population, restorations, ranks',k,len(S),1<<n,ranks)
for k in range(1,6):test(k)
def census(k,t):
 n=1<<t;q,r=divmod(k,n);miss=(n-r)*comb(q,2)+r*comb(q+1,2)
 return miss
for k in [8,11,16]:
 print('hidden',k,[census(k,t) for t in range((k-1).bit_length()+1)])
# K4. Exact deterministic answer profiles, plus even vs odd prior on a triangle.
G=list(combinations(range(4),2))
def read(x,c):return sum((x>>h&1)<<h for h,(i,j) in enumerate(G) if (c>>i^c>>j)&1)
V=list(range(64))
cuts=[sum((i>>t&1)<<i for i in range(4)) for t in range(2)]
tables=[[read(x,c) for c in cuts] for x in V]
priors=[[x for x in V if par(x & 11)==b] for b in [0,1]]
stats=[[[sorted(read(x,c) for x in P) for c in range(1,8)]][0] for P in priors]
assert stats[0]==stats[1]
R=run('cuts',[('finite',dict(records=[a[0] for a in tables],targets=V,probes=[[a[1] for a in tables]])),('finite',dict(records=tables,targets=V,actions=[V])),('finite',dict(records=[[0],[0]],targets=[0,1],probes=[[par(tables[P[0]][0]&11 | tables[P[0]][1]&11) for P in priors]]))])
assert R[0]['repair']['minimum']==1 and R[1]['memory']['states']==64 and R[2]['repair']['minimum']==1
