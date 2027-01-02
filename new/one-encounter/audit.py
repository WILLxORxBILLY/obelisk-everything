"""Second check without bank.py. Use grade images, graph subspaces and the raw receipts."""
import json
from collections import Counter
from pathlib import Path
assert __debug__
d=json.loads(Path('evidence/bank.json').read_text())
S=d['S']
ip=lambda x,y:(x&y).bit_count()%2
def polar(a):
 m=0
 for row in S:
  if ip(row,a):m^=row
 return m
b=[polar(a)for a in range(256)]
assert len(set(b))==256
Q=lambda a:sum(ip(a,y)for y in S)//2%2
Y={b[a] for a in range(1,256) if not Q(a)}
Z=lambda x:((x&4)>>2)|((x&3)<<1)|((x&32)>>2)|((x&8)<<1)
assert sorted(Y)==d['Z']
def walk(z,a):
 return [v^a if ip(a,b[v]) else v for v in z]
for key,rec in d['lift'].items():
 t=int(key)
 assert set(map(int,rec['paths']))=={x for x in Y if Z(x)!=t}
 root=[b.index(x)for x in rec['root']]
 for x,L in rec['paths'].items():
  z=root
  assert all(Z(b[v])!=t for v in z)
  for a in L:
   assert a.bit_count()==1 and Q(a)==1
   last=z;z=walk(z,a)
   assert last[0]!=z[0] and all(Z(b[v])!=t for v in z)
  assert b[z[0]]==int(x)
  for a in reversed(L):z=walk(z,a)
  assert z==root
# Classify independent linear kernels without RREF. Split by the last unit
# direction. A space missing it is the graph of a linear functional.
def spaces(n,k):
 if k==0:
  yield ();return
 if k>n:return
 e=1<<(n-1)
 for v in spaces(n-1,k-1):yield v+(e,)
 for v in spaces(n-1,k):
  for code in range(1<<k):yield tuple(x|((code>>i&1)*e)for i,x in enumerate(v))
def mask(v):
 u=[0]
 for x in v:u.extend([x^a for a in u])
 return sum(1<<a for a in u)
for k,total in [(3,97155),(4,200787)]:
 forbidden={x:sum(1<<(x^z)for z in Y if Z(z)!=Z(x)and not (Z(x)==23 and z==9))for x in Y}
 n=0;success=Counter()
 large=sum(1<<a for a in range(256)if sum(ip(a,y)for y in S)==6)
 for r in spaces(8,8-k):
  n+=1;u=mask(r)
  if k==3:assert (u&large).bit_count()>=3
  for x,m in forbidden.items():
   if u&m==0:success[x]+=1
 assert n==total
 assert set(success)==({x for x in Y if len(d['F'][Z(x)])==6}if k==4 else set())
 print('Independent linear check, rank',k,'spaces',n,'stationary cases with a separating context',len(success))
# All equalities here are with respect to the specified avoiding component.
