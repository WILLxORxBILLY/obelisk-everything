"""Learn the minimal future record by restored contact, given only n."""
from itertools import combinations
from functools import lru_cache
from pathlib import Path
import random,json
def basis(n):return tuple(1<<i for i in range(n))
def form(rows,x,y):
 t=0
 while x:
  z=x&-x;x^=z;t^=rows[z.bit_length()-1]&y
 return bin(t).count('1')%2
@lru_cache(5000)
def expose(rows,end):
 n=len(rows);a=basis(n)
 queue=[(a,())];seen={a};base={};out=[]
 for frame,path in queue:
  v=frame[end]
  for key in sorted(base,reverse=True):
   if v>>key&1:v^=base[key]
  if v:
   base[v.bit_length()-1]=v;out.append((frame[end],path))
   if len(base)==n:break
  for i,(x,y) in enumerate(zip(frame,frame[1:])):
   if not form(rows,x,y):continue
   t=frame[:i]+(x^y,x)+frame[i+2:]
   if t not in seen:
    seen.add(t);queue.append((t,path+(i,)))
 assert len(out)==n
 m={0:0}
 for i,(x,_) in enumerate(out):m.update({k^x:v^(1<<i) for k,v in m.items()})
 return tuple(path for _,path in out),tuple(m[1<<i] for i in range(n))
def learn(n,ask):
 blocks=[(0,)]*n
 while True:
  start=0
  for i,(l,r) in enumerate(zip(blocks,blocks[1:])):
   a,b=len(l),len(r)
   left,u=expose(l,-1);right,v=expose(r,0)
   rect=[]
   for p in left:
    row=0
    for j,q in enumerate(right):
     path=[start+t for t in p]+[start+a+t for t in q]
     for h in path:assert ask(h)
     if ask(start+a-1):
      row|=1<<j
      assert ask(start+a-1) and ask(start+a-1)
     for h in reversed(path):assert ask(h) and ask(h)
    rect.append(row)
   if any(rect):
    z=list(l)+[e<<a for e in r]
    for k,x in enumerate(u):
     for j,y in enumerate(v):
      if form(rect,x,y):
       z[k]|=1<<(a+j);z[a+j]|=1<<k
    blocks[i:i+2]=[tuple(z)]
    break
   start+=a
  else:return blocks
def check(n,w):
 slots=list(basis(n));M=[0]*n
 for k,(i,j) in enumerate(combinations(range(n),2)):
  if w>>k&1:M[i]|=1<<j;M[j]|=1<<i
 cost=0
 def ask(i):
  nonlocal cost
  cost+=1
  x,y=slots[i:i+2]
  if not form(M,x,y):return 0
  slots[i:i+2]=[x^y,x];return 1
 blocks=learn(n,ask)
 assert tuple(slots)==basis(n)
 cuts=list(range(n+1))
 while True:
  for j in reversed(range(1,len(cuts)-1)):
   a,b,c=cuts[j-1:j+2]
   if any(t&((1<<c)-(1<<b)) for t in M[a:b]):
    cuts.pop(j);break
  else:break
 expected=[tuple((t>>a)&((1<<(b-a))-1) for t in M[a:b]) for a,b in zip(cuts,cuts[1:])]
 assert blocks==expected
 return cost
if __name__=='__main__':
 if not __debug__:raise ValueError('run with assertions on')
 rng=random.Random(20261220)
 results=[]
 for n in range(1,9):
  m=1<<(n*(n-1)//2)
  data=range(m) if n<=6 else rng.sample(range(m),100)
  costs=[check(n,w) for w in data]
  results.append(dict(n=n,checked=len(costs),exhaustive=len(data)==m,max_cost=max(costs),total=sum(costs)))
  print(results[-1],flush=True)
 Path(__file__).with_suffix('.json').write_text(json.dumps(results,indent=1)+'\n')

