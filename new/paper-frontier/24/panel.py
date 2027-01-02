from itertools import combinations
from pathlib import Path
import random,json
from functools import reduce
from operator import xor
G=[22,41,73,134,97,146,148,104]
E=[1<<i for i in range(8)]
V=range(256)
def B(x,y):return sum((g&y).bit_count() for i,g in enumerate(G) if x>>i&1)%2
def q(x):return (x.bit_count()+sum((g&x&((1<<i)-1)).bit_count() for i,g in enumerate(G) if x>>i&1))%2
def span(T):
 a=[0]
 for u in T:a+=[x^u for x in a]
 return a
def bins(S):
 return [sum(B(x,y)<<i for i,y in enumerate(S)) for x in V]
from functools import lru_cache
from itertools import combinations_with_replacement
FULL=(1<<256)-1
ones=sum(q(x)<<x for x in V)
A={x:sum(B(x,y)<<y for y in V) for x in V if q(x)}
def search(W,k):
 @lru_cache(None)
 def visit(X,t):
  if not X&ones:return False
  if not X&(FULL^ones):return True
  if t==0:return None
  # Decision tree Fourier l1 bound via restriction. Skip duplicate cuts.
  seen=set()
  for a in sorted(W):
   v=X&A[a];u=X^v
   if not u or not v or v in seen:continue
   seen.update([u,v])
   y=visit(u,t-1)
   if y is not None:
    z=visit(v,t-1)
    if z is not None:return [a,y,z]
 return visit(FULL,k)
def check(tree,x):
 d=0
 while type(tree)==list:
  a,u,v=tree
  tree=[u,v][B(x,a)];d+=1
 assert int(tree)==q(x)
 return d
def fixed(S,ops,verbose=False):
 L=bins(S)
 W=set(E)
 assert len(span(S))==16 and all(not B(x,y) for x in S for y in S)
 for a,b,c in ops:
  assert a in W and b in W and B(a,b) and a^b==c and c not in W
  W.add(c)
 answers=[]
 for p in range(16):
  X=[x for x in V if L[x]==p]
  out=next((t for i in range(3) for t in combinations(sorted(W),i) if xorL(L,t)==(p^15)),None)
  if out is None:return None
  def bit(x):return sum(B(a,x) for a in out)%2
  k=q(X[0])^bit(X[0])
  assert all(q(x)==k^bit(x) for x in X)
  answers.append([out,k])
 return answers
def xorL(L,t):return reduce(xor,(L[a] for a in t),0)
def generate(old):
 new={}
 for W,ops in old.items():
  for a,b in combinations(sorted(W),2):
   if a^b not in W and B(a,b):
    new.setdefault(W|{a^b},ops+[(a,b,a^b)])
 return new
if __name__=='__main__':
 from collections import Counter
 S=[1,8,32,64]
 front={frozenset(E):[]}
 for cost in range(5):
  print(cost,len(front),flush=True)
  for W,ops in front.items():
   H=fixed(S,ops)
   if H:
    print('fixed',ops,H)
    Path('panels.json').write_text(json.dumps(dict(ops=ops,first=S,tail=H))+'\n')
    break
  else:
   front=generate(front);continue
  break
 for k in [6,7,8]:
  T=search(E,k)
  print('stock',k,T is not None,flush=True)
  if T is not None:
   print(Counter(check(T,x) for x in V));break
if __name__=='__main__':
 for budget in (7,6):
  front={frozenset(E):[]}
  for cost in range(5):
   for j,(W,ops) in enumerate(front.items()):
    T=search(W,budget)
    if T is not None:
     print('adaptive',budget,cost,ops,sorted(Counter(check(T,x) for x in V).items()))
     Path(f'optimal{budget}.json').write_text(json.dumps(dict(ops=ops,tree=T))+'\n')
     break
   else:
    print('exclude depth',budget,'after',cost,'products',len(front),'stocks')
    front=generate(front);continue
   break
