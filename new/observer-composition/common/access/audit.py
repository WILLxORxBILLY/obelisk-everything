"""Rank six and rank eight anonymous shared observations, via integer word arithmetic."""
from functools import reduce
from itertools import combinations,product,permutations
from operator import xor
from pathlib import Path
import json,sys

J={6:[36,20,11,4,2,1],8:[22,41,73,134,97,146,148,104]}
def vec(v):return reduce(xor,v,0)
def lin(a,x):return vec(z for i,z in enumerate(a) if x>>i&1)
def dot(x,y):return (x&y).bit_count()%2
def U(v):return v^(15*dot(v,15))
def apply(w,v):return U(v) if w else v
def rank(a):
 pivots={}
 for x in a:
  while x:
   k=x.bit_length()
   if k not in pivots:pivots[k]=x;break
   x^=pivots[k]
 return len(pivots)
def init(n):
 global L,B,Y,frames
 j=J[n]
 L=[lin(j,v)for v in range(1<<n)]
 B=lambda a,b:dot(a,L[b])
 Y=lambda w,a,b:apply(w,apply(w,L[a])&apply(w,L[b]))
 frames=[[apply(w,1<<i)for i in range(n)]for w in [0,1]]
def roster(w,x,y):return [x,y,L[x],Y(w,x,y),L[y],L[L[x]],L[L[y]]]
def words(r):return sum(B(r[i],r[j])<<k for k,(i,j) in enumerate(combinations(range(len(r)),2)))
def minimum(N,D,force=0):
 assert 0 not in D
 q=[i for i in range(N) if not (force>>i)&1]
 left=[d for d in D if not d&force]
 hit={i:sum(1<<j for j,a in enumerate(left)if (a>>i)&1) for i in q}
 goal=(1<<len(left))-1
 for k in range(N+1):
  ans=[v for v in combinations(q,k) if covers(v,hit,goal)]
  if ans:return dict(minimum=k+force.bit_count(),count=len(ans),sample=sorted([i for i in range(N) if force>>i&1]+list(ans[0])))
 raise ValueError
def covers(v,hit,goal):
 z=0
 for i in v:z|=hit[i]
 return z==goal
def initial():
 init(6)
 carriers=[(w,x,y)for w in range(2)for x,y in product(range(64),repeat=2)if B(x,y)]
 ans={}
 for v in carriers:
  a=roster(*v)
  ans[v]=words(a)|(B(1,a[1])<<21)|(B(1,a[0]^a[3])<<22)|(B(a[6],Y(v[0],a[3],a[5]))<<23)
 target=[(i,7,39)for i in [0,1]]
 raw=(1<<21)-1
 refs=[ans[t]&raw for t in target]
 fibres=[[u for u in carriers if (ans[u]&raw)==r]for r in refs]
 assert fibres==[[(0,7,20),(0,7,23),(0,7,36),(0,7,39),(1,52,24),(1,52,40)],[(1,7,23),(1,7,39)]]
 for i in range(7):assert vec(roster(*u)[i]for u in fibres[0][:4])==0
 metrics={}
 orbit={(w,7,y) for w in [0,1]for y in [23,39]}
 for n,X,keep,same in [
  ('common',[u for u in carriers if u[1]^u[2] in (16,32)],raw,orbit),
  ('resident',[u for u in carriers if u[1]^u[2] in frames[u[0]]],raw,orbit),
  ('extraY',carriers,raw|(1<<23),orbit),
  ('anchored',carriers,(1<<23)-1,set(target))]:
  dif={(ans[u]^ans[t])&keep for t in target for u in X if u not in same or t[0]!=u[0]}
  report=minimum(keep.bit_length(),dif)
  cost=minimum(keep.bit_length(),dif,(1<<11))
  for indices in [report['sample'],cost['sample']]:
   assert all(keep>>j&1 for j in indices)
  metrics[n]=dict(total=len(X),free=report,withSelector=cost)
  if n=='resident':
   test=sum(1<<i for i in [1,2,5,8,11,14,17]);assert all(d&test for d in dif)
   assert report['minimum']==7 and report['count']==590
  if n=='common':assert report['minimum']==5 and report['count']==104
 assert all(ans[t]>>21==4 for t in target)
 a6=[1,2,4,8,16,32]
 G=[]
 for w in [0,1]:
  f=frames[w]
  iso=[]
  for p in permutations(f):
   if all(B(f[i],f[j])==B(p[i],p[j]) for i,j in combinations(range(6),2)):
    iso.append([lin(p,apply(w,v))for v in a6])
  assert iso==[a6,[2,1,4,8,32,16]]
  A=roster(w,7,39);X,Y0,S,C,D,E,F=A
  t=[X,Y0,S,D,E,F];assert t==[7,39,59,58,55,19]
  assert [lin(t,z)for z in [12,62,51,39,18,3]]==a6
  assert [lin(t,z)for z in [20,11,40,51,34]]==[12,26,41,4,52]
  s=15^(15*B(15,S*B(S,C)))
  assert [v^(s if v<16 else 0) for v in a6]==f
  short=[X,Y0,S,C,L[C],L[Y0^S]]
  assert rank(short)==6
  masks=[next(j for j in range(64)if lin(short,j)==e)for e in a6]
  G.append(dict(operands=A,swap=iso[1],short=short,axisMasks=masks))
 return dict(samples=G,prices=metrics,fibres=fibres,order=list(combinations('xySCDEF',2)))
