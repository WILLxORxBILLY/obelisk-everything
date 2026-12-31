from collections import Counter
from itertools import product
def solve(R,acts):
 f=[0]*16
 for j,v in enumerate(R):
  for k in range(16):
   if k>>j&1:f[k]|=v
 # reachable pairs, detect forced success
 start=(15,15); queue=[start];seen={start};choices={}
 for u,v in queue:
  rows=[]
  for a in acts:
   b=a^(15 if a.bit_count()%2 else 0)
   branches=[]
   for i,j in ((a,b),(a^15,b^15)):
    s,t=f[u&i],f[v&j]
    if s and t:
     y=tuple(sorted((s,t)))
     if y not in seen:queue.append(y);seen.add(y)
     branches.append(y)
   rows.append(branches)
   if not branches:break
  choices[(u,v)]=rows
 won=set()
 for depth in range(1,len(queue)+1):
  more={x for x in queue if x not in won and any(all(y in won for y in l) for l in choices[x])}
  if start in more:return depth
  if not more:
   # Postfixed losing set. Every command has an indistinguishable response.
   closed=seen-won
   assert start in closed
   assert all(all(any(y in closed for y in branch) for branch in choices[x]) for x in closed)
   return 0
  won|=more
 return 0
def allR():
 for R in product(*([x for x in range(16) if x>>i&1] for i in range(4))):yield R

from itertools import combinations,permutations
from functools import reduce
from operator import xor
from pathlib import Path
import json
def parity(x):
 return x.bit_count()&1
A,B=(1,2,4,8),(14,13,11,7)
P=(16,32,64,128)
def L(x):
 return ((x&85)<<1)^((x&170)>>1)^((x&51)<<2)^((x&204)>>2)^((x&15)<<4)^((x&240)>>4)
def hit(a,b):
 return parity(a&L(b))
def turn(a,b):
 return a^b if hit(a,b) else b
def edges(C):
 return sum(hit(u,v) for u,v in combinations(C,2))
def charge(x):
 return (x.bit_count()+edges([1<<i for i in range(8) if x>>i&1]))&1
def posclosure(C):
 S=set(C)
 while True:
  added={i^j for i,j in combinations(S,2) if hit(i,j)}-S
  if not added:return S
  S.update(added)
def ambient():
 for i,C in enumerate([A+P,B+P]):
  assert edges(C)==12+8*i
  assert len({reduce(xor,z) for z in product(*[(0,q) for q in C])})==256
  assert posclosure(C)=={x for x in range(256) if charge(x)} and len(posclosure(C))==120
  for x in range(256):
   assert reduce(xor,(turn(u,x)^x for u in C))==L(x)
   assert L(L(x))==x
  assert [sum(hit(x,v)<<i for i,v in enumerate(A)) for x in range(0,256,16)]==list(range(16))
 print('Both full positive closures, independence, 12/20 edges, 256 identical dynamics verified.')
def plans():
 for positive in [0,1]:
  menu=[x for x in range(0,256,16) if not positive or charge(x)]
  count=0
  for a,l,r in product(menu,repeat=3):
   def word(x):
    b=hit(a,x)
    return b,hit(r if b else l,x)
   separates=not set(map(word,A))&set(map(word,B))
   g=a>>4
   manual=g.bit_count()==2 and all(parity(d)==1 and len({hit(d,x) for x in A if hit(a,x)==j})==1 for j,d in enumerate([l,r]))
   assert separates==manual
   if separates:
    assert l^r not in (0,a) and not hit(l^r,a)
   count+=separates
  print('Successful adaptive plans','positive' if positive else 'all',count)
  assert count==(64 if positive else 96)
 for v in A+B:
  u=turn(48,v)^v
  a=turn(112,turn(16,u))^16
  assert a==turn(80^u,64)
  assert a==(64 if hit(48,v) else 16)
  assert hit(48,turn(a,v)^v)==hit(a,v)==(v in B)
  assert sum(hit(k,v) for k in P[:3])>=2 if v in B else sum(hit(k,v) for k in P[:3])<=1
 assert all(charge(x) for x in (48,16,112,64,80)) and charge(96)==0
# Independent oriented depth test. States here distinguish the two worlds.
def policy(R,acts):
 def search(u,v,depth):
  if not u:return '20'
  if not v:return '12'
  if depth==0:return
  for a in acts:
   z=[]
   for b in (0,1):
    def step(t,C):
     return reduce(int.__or__,[R[i] for i in range(4) if t>>i&1 and hit(a*16,C[i])==b],0)
    h=search(step(u,A),step(v,B),depth-1)
    if h is None:break
    z.append(h)
   if len(z)==2:return [16*a,*z]
 for n in range(1,4):
  q=search(15,15,n)
  if q is not None:return q
def work():
 ambient();plans()
 bank=([1,2,3,4,5,6,8],[1,2,3,4,5,8])
 D=Counter();prices={}
 for R in allR():
  key=''.join(format(x,'x') for x in R)
  tags=[]
  for i,acts in enumerate(bank):
   d=solve(R,acts)
   by2=any(all(reduce(int.__or__,(R[k] for k in range(4) if ((a>>k)&1)==b))!=15 for b in (0,1)) for a in acts if a.bit_count()==2)
   assert by2==(d==2)
   assert d in (0,2,3)
   k=sum(v.bit_count() for v in R)
   tags.append(d);D[i,d,k]+=1
  prices[key]=tags
 assert len(prices)==4096
 for mode in (0,1):
  total=0;ok=0
  for R in allR():
   if any(((R[i]>>j)^(R[j]>>i))&1 for i in range(4) for j in range(i)):continue
   total+=1
   key=''.join(format(y,'x') for y in R)
   compat=any((not mode or a^b!=3) and
     all((R[i]>>j)&1==0 for i,j in ((a,c),(a,d),(b,d)))
     for a,b,c,d in permutations(range(4)))
   assert prices[key][mode]==(2 if compat else 0)
   ok+=int(compat)
  print('Reciprocal movement, path criterion, positive only',mode,ok,'of',total)
  assert total==64
  assert D[mode,2,12]==(8 if mode else 12) and D[mode,3,13]==(16 if mode else 24)
 for i in range(2):
  print('Positive only' if i else 'All masks',[(d,sum(D[i,d,k] for k in range(17))) for d in (2,3,0)])
  assert all(max(k for j,h,k in D if j==i and h==d)==cap for d,cap in ((2,12),(3,13)))
 sample={}
 for key in ['1248','bbee','37ff','ffff']:
  R=tuple(map(lambda x:int(x,16),key))
  sample[key]=[policy(R,acts) for acts in bank]
  assert [x is not None for x in sample[key]]==list(map(bool,prices[key]))
  print('Policy',key,prices[key],sample[key])
 Path('census.json').write_text(json.dumps(dict(costs=prices,sample=sample),separators=(',',':'))+'\n')
if __name__=='__main__':work()
