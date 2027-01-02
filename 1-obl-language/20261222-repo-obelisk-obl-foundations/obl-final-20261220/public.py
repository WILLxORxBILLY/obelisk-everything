from itertools import combinations, product
from collections import Counter, deque
from pathlib import Path
import json
D=Path(__file__).resolve().parent
S=D.parent/'obl-settlement-20261220/inquiry'
def prepare(n):
 global edges,atlas,steps,adj
 edges=list(combinations(range(n),2))
 adj=[edges.index((i,i+1)) for i in range(n-1)]
 def b(w,i,j):return (w>>edges.index(tuple(sorted([i,j]))))&1 if i!=j else 0
 def step(w,i):
  if not b(w,i,i+1):return w
  base=[[a] for a in range(n)]
  base[i]=[i,i+1];base[i+1]=[i]
  return sum((sum(b(w,a,c) for a in base[x]for c in base[y])%2)<<k for k,(x,y) in enumerate(edges))
 atlas=range(1<<len(edges))
 steps=[[step(w,i) for w in atlas] for i in range(n-1)]
def pub(w):return sum(((w>>j)&1)<<i for i,j in enumerate(adj))
def search(worlds,target):
 start=tuple(worlds)
 q=deque([(start,())]);seen={start};sep={};hist=Counter();stale=0
 while q:
  v,word=q.popleft()
  hist[len(word)]+=1
  for i,j in enumerate(adj):
   z=tuple(w>>j&1 for w in v)
   if len(set(z))==1:
    if not z[0]:continue
    nxt=tuple(steps[i][w]for w in v)
    if nxt not in seen:seen.add(nxt);q.append((nxt,word+(i,)))
   elif len(set(zip(z,target)))==2:
    sep[word+(i,)]=z[0]^target[0]
   else:stale+=1
 return dict(states=len(seen),hist=dict(hist),excluded=stale,words=len(sep),best=min(sep,key=len,default=None),invert=sep.get(min(sep,key=len,default=None)))
if __name__=='__main__':
 prepare(5);tasks=json.loads((S/'tasks.json').read_text());records=[]
 full=json.loads((S/'depth.json').read_text())['tasks']
 for i,worlds in enumerate(tasks):
  target=[w>>2&1 for w in worlds]
  a=search(worlds,target)
  a.update(i=i,menu=worlds,mask=pub(worlds[0]),target=target,private=full[i].get('depth'))
  records.append(a)
 print(Counter(len(x['best'] or ())for x in records),Counter((x['private'] is None,x['best'] is None)for x in records),max(x['states']for x in records))
 print([x for x in records if x['best']][:2])
 print(records[63])
 (D/'public.json').write_text(json.dumps(records,indent=1))
 for i in range(16):
  w=[w for w in atlas if pub(w)==i];print(i,search(w,[x>>2&1 for x in w])['best'])

