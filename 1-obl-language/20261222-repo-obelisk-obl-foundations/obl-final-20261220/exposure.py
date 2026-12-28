"""Exact binary-task decision trees. Minimize the number of observable transcripts first.
Each action is its own inverse squared on guard 1, a no-op on guard 0.
A branch can therefore restore the input world with no further splits.
"""
from sources import *
from itertools import combinations
from functools import lru_cache
from collections import Counter,deque
tasks=get(D.parent/'obl-settlement-20261220/inquiry/tasks.json')
prior=get(D/'public.json')
edges=list(combinations(range(5),2))
def cross(w,j):
 x,y=j,j+1
 def bit(a,b):return (w>>edges.index(tuple(sorted((a,b)))))&1
 if bit(x,y)==0:return w
 out=w
 for i in range(5):
  if i==x or i==y:continue
  u,v=bit(i,x),bit(i,y)
  if v:out^=1<<edges.index(tuple(sorted((i,x))))
  if u!=v:out^=1<<edges.index(tuple(sorted((i,y))))
 return out
jump=[[cross(w,j)for w in range(1024)]for j in range(4)]
view=[[w>>edges.index((a,a+1))&1 for w in range(1024)]for a in range(4)]
assert all(t[t[x]]==i for t in jump for i,x in enumerate(t))
def solve(i,menu):
 truth={w:w>>2&1 for w in menu}
 log={}
 @lru_cache(None)
 def search(W):
  T=tuple(truth[j]for j in W)
  if len(set(T))==1:return {(1-T[0],T[0]):T[0]}
  queue=deque([(W,())]);seen={W};cuts={}
  while queue:
   s,wd=queue.popleft()
   for a in range(4):
    bits=tuple(view[a][w]for w in s)
    if len(set(bits))==1:
     if not bits[0]:continue
     nxt=tuple(jump[a][w] for w in s)
     if nxt not in seen:seen.add(nxt);queue.append((nxt,wd+(a,)))
    else:
     if len(set(zip(bits,T)))==2:
      log[W]=[len(seen),'exact']
      return {(1,1):[wd+(a,),T[0]^bits[0],None]}
     cuts.setdefault(bits,wd+(a,))
  log[W]=[len(seen),len(cuts)]
  candidates={}
  for bits,wd in cuts.items():
   left,right=[search(tuple(w for x,w in zip(bits,W) if x==v))for v in range(2)]
   for (u,v),l in left.items():
    for (p,q),r in right.items():candidates.setdefault((u+p,v+q),[wd,l,r])
  return {c:x for c,x in candidates.items() if not any(s<=c[0] and t<=c[1] and (s,t)!=c for s,t in candidates)}
 out=search(tuple(menu));front=sorted(out)
 best=min(front,key=lambda p:(sum(p),max(p),p)) if out else None
 assert bool(best)==bool(prior[i]['private'])
 assert (best==(1,1))==bool(prior[i]['best'])
 return dict(i=i,frontier=front,minimum=sum(best) if best else None,peak=min(map(max,front)) if front else None,chosen=out.get(best),visited=sum(x[0]for x in log.values()),subsets=len(log),root=log[tuple(menu)])
if __name__=='__main__':
 answers=[]
 for i,m in enumerate(tasks):
  z=solve(i,m);answers.append(z);print(i,z['minimum'],z['peak'],z['visited'],flush=True)
 save('exposure.json',answers)
 print(Counter(a['minimum'] for a in answers),Counter(a['peak']for a in answers),sum(a['visited'] for a in answers),answers[63])

